From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: 2.9.4 -> 2.9.6
Date: Mon, 30 Apr 2018 19:23:18 +0000
Message-ID: <39744.c385502014@nixpkgs.nixlore.dev>
In-Reply-To: <39744@nixpkgs.nixlore.dev>
References: <39744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39744#issuecomment-385502014
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW `rebuild-amount.sh` reports:

```
      8 x86_64-darwin
     14 x86_64-linux

cabal2nix.x86_64-darwin                                                       doc=/nix/store/d8gyib4nl96shrx4rk0165qifdybfz8s-cabal2nix-2.9.2-doc;/nix/store/m5y9g06y8yhia1r8ji97x7q710yqgrsy-cabal2nix-2.9.2
cabal2nix.x86_64-linux                                                        doc=/nix/store/zgf4q9xgy4nrzhp0c74w4f8b8fqb8kly-cabal2nix-2.9.2-doc;/nix/store/brid3c9wkh9y3s0il49w8qd4nfqnfsgx-cabal2nix-2.9.2
crip.x86_64-linux                                                             /nix/store/rb7411v3vv7fcna9pw2vffznjh54qwqg-crip-3.9
cvs.x86_64-darwin                                                             /nix/store/sqjjlcz5qkbrhmxq5b16kwfn13qkzxhi-cvs-1.12.13
cvs.x86_64-linux                                                              /nix/store/s5xdgy8898nj9h66f65gpyf9ib9dir17-cvs-1.12.13
cvs2svn.x86_64-darwin                                                         /nix/store/ia51gk6yblb7nbh87c8yvmqqgmz7sgfa-cvs2svn-2.4.0
cvs2svn.x86_64-linux                                                          /nix/store/m31vw4jdqzknxkcpkmpg6l17rbqg25zi-cvs2svn-2.4.0
cvs_fast_export.x86_64-linux                                                  /nix/store/x6g4i3g1wi16z7gmj2am2y3nqppzwqpi-cvs-fast-export-1.32
cvsps.x86_64-darwin                                                           /nix/store/1wgsb5ka3j1smgi3cps3vbdd2x14li9d-cvsps-2.1
cvsps.x86_64-linux                                                            /nix/store/g9yxkw6ab09z4l3q11knf8fm4vivl2rr-cvsps-2.1
nano.x86_64-darwin                                                            info=/nix/store/dblpgzqg1h9n7hjbsdrs6yikvbg5dvkn-nano-2.9.6-info;/nix/store/k7d7smzyqgz93fl6xm52j7p9m3fg3kdf-nano-2.9.6
nano.x86_64-linux                                                             info=/nix/store/havwvbj6lj9r0zk8kjs8fp48c9vfcq5d-nano-2.9.6-info;/nix/store/1wisca9z49fp47ngy5pbss35ixmlqjfy-nano-2.9.6
nix-prefetch-cvs.x86_64-darwin                                                /nix/store/g0nhsmn8yfp3rvrhdbl7sinil6lccimc-nix-prefetch-cvs
nix-prefetch-cvs.x86_64-linux                                                 /nix/store/46dpiqm5gm2j5r1kl4qqjgc3gvavjl0h-nix-prefetch-cvs
nix-prefetch-scripts.x86_64-darwin                                            /nix/store/8w30fwry2gqmgrb9n4v29d4i88vgnjrs-nix-prefetch-scripts
nix-prefetch-scripts.x86_64-linux                                             /nix/store/8n257dm98492kkyh7nfnx5j0pnxadpq1-nix-prefetch-scripts
nix-update-source.x86_64-darwin                                               /nix/store/6d7csf01ni3vmqcybfrprn5f7chgwjj9-nix-update-source-0.5.0
nix-update-source.x86_64-linux                                                /nix/store/b4sz0hf2h5zg5kjdhyjybayajisk48lf-nix-update-source-0.5.0
openmw.x86_64-linux                                                           /nix/store/a55v3hcfmm03xnx2cslzfwwk0ffi4sn7-openmw-0.43.0
osquery.x86_64-linux                                                          /nix/store/b35qf7c4ck7bpn7l1hblfq41ad6b1gws-osquery-3.2.2
reposurgeon.x86_64-linux                                                      /nix/store/fmif48vqppf55nxpk1rj98ihh7krgp31-reposurgeon-3.28
rssh.x86_64-linux                                                             /nix/store/mck8wr98j17vskn068b16w9npy2znby4-rssh-2.3.4
```
