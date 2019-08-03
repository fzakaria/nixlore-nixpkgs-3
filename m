From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOs Unstable channel nixos-19.09 update failed with exit code 2
Date: Sat, 03 Aug 2019 04:40:25 +0000
Message-ID: <65665.c517893821@nixpkgs.nixlore.dev>
In-Reply-To: <65665@nixpkgs.nixlore.dev>
References: <65665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65665#issuecomment-517893821
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any idea how to fix would be helpful

Additional information if I am running nixos-rebuild switch wihout --upgrade I don't get the error as in below

```
nixos-rebuild switch                                     2217ms
unpacking 'https://github.com/rycee/home-manager/archive/master.tar.gz'...
building Nix...                               
building the system configuration...
these derivations will be built:
  /nix/store/27axqvpn2md4l7awfbx0bqwzz6c7ssg8-options-db.xml.drv
  /nix/store/2qfsiiyiy5f25zxw67kcy4rdgpif36qg-generated-docbook.drv
  /nix/store/07vkiq7gzp5spv1w81s7akgpdzyv0359-home-manager-manual-combined.drv
  /nix/store/wiyj62hlrgbkbgc4brv4akqd2w4c6qpx-manual-olinkdb.drv                            
  /nix/store/n4kmx7qrffxzjjgb11im5vf7ra0aimmm-home-manager-manpages.drv
  /nix/store/6w57b9bw1wyq0g5a8khjxihddprl7br6-home-manager-path.drv
  /nix/store/kgpjqrny8raz4b7pnv4718zbzxbsz18i-activation-script.drv                         
  /nix/store/cjh6gg4j3yk2fk28vhzx683p8lbf64vj-hm_homemudrii.cache.keep.drv
  /nix/store/klh0q8idxjbn2jfaqmrshk0ncwkwwijh-home-manager-files.drv
  /nix/store/8q7qa0cwvpkj6bgzlmw70y3xn582g9mr-home-manager-generation.drv
  /nix/store/ymnzbj2lm3mbnhlldqq2iyhzajwml13c-activate-mudrii.drv
  /nix/store/zqjqqxvzj5a9j7m85vvx3b2wrs9104b3-unit-home-manager-mudrii.service.drv
  /nix/store/kkwd2cw1v1g8nkzdw4szlnghcaz7qrn3-system-units.drv
  /nix/store/hm7qwf4kk30ij05jih9p5gkjijmzk4l6-etc.drv
  /nix/store/y7bkps6z5xaz9xy3jdma795p69n8397h-nixos-system-nixos-19.09pre185259.362be9608c3.
drv                    
building '/nix/store/cjh6gg4j3yk2fk28vhzx683p8lbf64vj-hm_homemudrii.cache.keep.drv'...      
building '/nix/store/27axqvpn2md4l7awfbx0bqwzz6c7ssg8-options-db.xml.drv'...  
building '/nix/store/klh0q8idxjbn2jfaqmrshk0ncwkwwijh-home-manager-files.drv'...            
building '/nix/store/2qfsiiyiy5f25zxw67kcy4rdgpif36qg-generated-docbook.drv'...             
building '/nix/store/07vkiq7gzp5spv1w81s7akgpdzyv0359-home-manager-manual-combined.drv'...
                                              
manual-combined.xml validates                                                               
                       
man-pages-combined.xml validates    
building '/nix/store/wiyj62hlrgbkbgc4brv4akqd2w4c6qpx-manual-olinkdb.drv'...
Writing /nix/store/m6fi8s1hgr6gsskwgzr3aqpjma998brq-manual-olinkdb/manual.db for book(book-h
ome-manager-manual)                                                                         
building '/nix/store/n4kmx7qrffxzjjgb11im5vf7ra0aimmm-home-manager-manpages.drv'...
Warn: AUTHOR sect.: no personblurb|contrib for Home Manager contr                           Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/contr
Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/perso                       
Note: Writing /nix/store/is8nsgfqw22b61iw35692jvcnxx3izff-home-manager-manpages/share/man/ma
n5/home-configuration.nix.5                   
Warn: AUTHOR sect.: no personblurb|contrib for Home Manager contr                           
Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/contr
Note: AUTHOR sect.: see http://www.docbook.org/tdg5/en/html/perso                           
Note: Writing /nix/store/is8nsgfqw22b61iw35692jvcnxx3izff-home-manager-manpages/share/man/ma
n1/home-manager.1                                                                           
building '/nix/store/6w57b9bw1wyq0g5a8khjxihddprl7br6-home-manager-path.drv'...
created 327 symlinks in user environment                                                    
building '/nix/store/kgpjqrny8raz4b7pnv4718zbzxbsz18i-activation-script.drv'...
building '/nix/store/8q7qa0cwvpkj6bgzlmw70y3xn582g9mr-home-manager-generation.drv'...
building '/nix/store/ymnzbj2lm3mbnhlldqq2iyhzajwml13c-activate-mudrii.drv'...
building '/nix/store/zqjqqxvzj5a9j7m85vvx3b2wrs9104b3-unit-home-manager-mudrii.service.drv'.
..                     
building '/nix/store/kkwd2cw1v1g8nkzdw4szlnghcaz7qrn3-system-units.drv'...
building '/nix/store/hm7qwf4kk30ij05jih9p5gkjijmzk4l6-etc.drv'...
building '/nix/store/y7bkps6z5xaz9xy3jdma795p69n8397h-nixos-system-nixos-19.09pre185259.362b
e9608c3.drv'...        
updating GRUB 2 menu...                                                                     
stopping the following units: home-manager-mudrii.service
activating the configuration...                                                             
setting up /etc...                                                                          
reloading user units for mudrii...
setting up tmpfiles                                                                         starting the following units: home-manager-mudrii.service
```
