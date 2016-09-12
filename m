From: "np" <np@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] docker: 1.10.3 -> 1.12.1
Date: Mon, 12 Sep 2016 11:45:05 +0000
Message-ID: <18481.c246323067@nixpkgs.nixlore.dev>
In-Reply-To: <18481@nixpkgs.nixlore.dev>
References: <18481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18481#issuecomment-246323067
X-GitHub-Login: np
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While installing `nix-env -f '<upstream>' -iA docker` I'm getting:
```
collision between ‘/nix/store/jp9vg0rirwywbxdig8f7257zy4hi6387-docker-1.12.1-client/bin/docker’ and ‘/nix/store/7jbrm8d5w3j98h89ssfdrvkzipjdnz0p-docker-1.12.1/bin/docker’; use ‘nix-env --set-flag priority NUMBER PKGNAME’ to change the priority of one of the conflicting packages
```
