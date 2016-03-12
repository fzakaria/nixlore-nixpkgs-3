From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdevelop: 4.7.1 -> 4.7.3
Date: Sat, 12 Mar 2016 15:20:12 +0000
Message-ID: <13843.c195759722@nixpkgs.nixlore.dev>
In-Reply-To: <13843@nixpkgs.nixlore.dev>
References: <13843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13843#issuecomment-195759722
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building this on current nixpkgs-unstable, but it fails during the patch phase:

```
applying patch /nix/store/czasppzmbkvaq5nzg0jsaa28xdmqxbix-svn-1.9.patch
patching file plugins/subversion/kdevsvncpp/client_ls.cpp
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
3 out of 3 hunks ignored -- saving rejects to file plugins/subversion/kdevsvncpp/client_ls.cpp.rej
patching file plugins/subversion/kdevsvncpp/dirent.cpp
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file plugins/subversion/kdevsvncpp/dirent.cpp.rej
patching file plugins/subversion/kdevsvncpp/dirent.hpp
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file plugins/subversion/kdevsvncpp/dirent.hpp.rej
```
