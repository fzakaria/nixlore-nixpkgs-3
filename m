From: "kliu128" <kliu128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ack` installs, but reports "use: command not found"
Date: Tue, 25 Sep 2018 03:06:58 +0000
Message-ID: <47302.c424192870@nixpkgs.nixlore.dev>
In-Reply-To: <47302@nixpkgs.nixlore.dev>
References: <47302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47302#issuecomment-424192870
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work for me on NixOS unstable.

```
[nix-shell:~/Documents/zero]$ ack --help                                                                                                                    
Usage: ack [OPTION]... PATTERN [FILES OR DIRECTORIES]                                                                                                       
                                                                                                                                                            
Search for PATTERN in each source file in the tree from the current                                                                                         
directory on down.  If any files or directories are specified, then                                                                                         
only those files and directories are checked.  ack may also search                                                                                          
STDIN, but only if no file or directory arguments are specified,                                                                                            
or if one of them is "-".                                                                                                                                   
                                                                                                                                                            
Default switches may be specified in ACK_OPTIONS environment variable or                                                                                    
an .ackrc file. If you want no dependency on the environment, turn it                                                                                       
off with --noenv.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.0-rc4, NixOS, 19.03.git.77f3f43 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.2`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`
