#!/usr/bin/perl 
#Auther : Latheefp@gmail.com
#Purpose: Printing the Emc Power Devices With LUN ID
my $PSUE;
my $LUN;
my $DISK;
my @array;
my $PHY;
my $OldPSUE;
my $count;
my $LEN;
print "=================================================\n Pseudo name     :LUN ID:PhysicalDIsks\n=================================================\n";

open(FILE, "/etc/powermt display dev=all|");
while (<FILE>) {
				chomp;

				if ( /Pseudo name/ )
				 {
						$_=~s/name=|Pseudo//g;
						$PSUE=$_;
						$LEN=`echo $PSUE|wc -c`;
						if ($LEN < 15)
						{
								for ($count=$LEN; $count<=15; $count++)
								{
								$PSUE="$PSUE ";
								}
						}
				 }
                                                                
				if ( /Logical device/ ) {
								$_=~s/Logical device ID=//g;
								$LUN=$_;
				  }

				if ( /pci/ ) {
						   $_=~s/Logical device ID=//g;
								@array = split (/\s+/, $_);
						   $PHY="$array[2] :  $PHY";
				  }


				if (/^$/) {
								if ($OldPSUE ne $PSUE)
								{
								print "$PSUE : $LUN: $PHY \n";
								}

				 $PHY="";
				 $OldPSUE=$PSUE;
				}
				}
close(FILE);

