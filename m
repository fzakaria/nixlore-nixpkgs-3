From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs package recipes given wrong names
Date: Sat, 21 Jul 2018 14:32:43 +0000
Message-ID: <43893.c406800406@nixpkgs.nixlore.dev>
In-Reply-To: <43893@nixpkgs.nixlore.dev>
References: <43893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43893#issuecomment-406800406
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this error related?
```
builder for '/nix/store/72qqapl5xjagjw6zgp559alkqnlmsnzs-emacs-orgit-20180318.1301.drv' failed with exit code 255; la
st 10 log lines:                                                                                                    
  Generating autoloads for orgit.el...
  Generating autoloads for orgit.el...done
  Wrote /nix/store/594fnmdbiqvi7r1nam2pf79hvy74xs32-emacs-orgit-20180318.1301/share/emacs/site-lisp/elpa/orgit-201803
18.1301/orgit-autoloads.el                                                                                          
  Wrote /nix/store/594fnmdbiqvi7r1nam2pf79hvy74xs32-emacs-orgit-20180318.1301/share/emacs/site-lisp/elpa/orgit-201803
18.1301/orgit-autoloads.el                                                                                          
  Checking /nix/store/594fnmdbiqvi7r1nam2pf79hvy74xs32-emacs-orgit-20180318.1301/share/emacs/site-lisp/elpa/orgit-201
80318.1301...                                                                                                       
  Compiling /nix/store/594fnmdbiqvi7r1nam2pf79hvy74xs32-emacs-orgit-20180318.1301/share/emacs/site-lisp/elpa/orgit-20
180318.1301/orgit-autoloads.el...                                                                                   
  Compiling /nix/store/594fnmdbiqvi7r1nam2pf79hvy74xs32-emacs-orgit-20180318.1301/share/emacs/site-lisp/elpa/orgit-20
180318.1301/orgit-pkg.el...                                                                                         
  Compiling /nix/store/594fnmdbiqvi7r1nam2pf79hvy74xs32-emacs-orgit-20180318.1301/share/emacs/site-lisp/elpa/orgit-20
180318.1301/orgit.el...                                                                                             
  Done (Total of 1 file compiled, 2 skipped)
  Searching for program: No such file or directory, git
cannot build derivation '/nix/store/pklmy0y2qggy969abzcyxk51h781ij0g-emacs-with-packages-26.1.drv': 1 dependencies co
uldn't be built                                                                                                     
building '/nix/store/2fdz4r9apqbs71sq77k48y1b8wig5yrv-wmTools.drv'...
cannot build derivation '/nix/store/sjc5f68177247d8as1a4i1cfrna64pil-emacsTools.drv': 1 dependencies couldn't be buil
t                                                                                                                   
cannot build derivation '/nix/store/9h2syfz2gg8a1qha67qg034pqwyls36d-system-applications.drv': 1 dependencies couldn'
t be built                                                                                                          
cannot build derivation '/nix/store/11a8c9s5akcrj1mqh2z1yvpbh37fdsps-system-path.drv': 1 dependencies couldn't be bui
lt                                                                                                                  
cannot build derivation '/nix/store/nk4i0d5fr5rbw2rw2ayhsvzhq6195jfq-darwin-system-18.09pre-git.drv': 1 dependencies 
couldn't be built
```
