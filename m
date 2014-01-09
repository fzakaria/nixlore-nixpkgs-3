From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive-core-2013 and texlive-extra-2013 have conflicts
Date: Thu, 09 Jan 2014 08:18:35 +0000
Message-ID: <1477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1477
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I try to install texlive-extra-2013 after texlive-core-2013, I got the following error. `nix-env --set-flag priority` does not work for this. How can I solve this? 

```
> nix-env -i texlive-extra-2013 
installing `texlive-extra-2013'
building path(s) `/nix/store/myb5c0sbza0f8dgh2abdw61s2r88jp9i-user-environment'
collision between `/nix/store/y4p5i6fwwh70l9hxpj7q9g6brnjls3pl-texlive-extra-2013/share/texmf-dist/bibtex/csf/base/88591lat.csf' and `/nix/store/lln3l0ccdvnskckq977wac42dw7hysgx-texlive-core-2013/share/texmf-dist/bibtex/csf/base/88591lat.csf'; use `nix-env --set-flag priority NUMBER PKGNAME' to change the priority of one of the conflicting packages
builder for `/nix/store/knn4cfac1gp7mbgh7rr9ah1cnrrmn9xc-user-environment.drv' failed with exit code 255
error: build of `/nix/store/knn4cfac1gp7mbgh7rr9ah1cnrrmn9xc-user-environment.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1477
