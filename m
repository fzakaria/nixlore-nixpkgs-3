From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell issues 'closeNest: command not found' error
Date: Tue, 20 May 2014 16:12:25 +0000
Message-ID: <2707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2707
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It happens with the following command

```
$ nix-shell $NIX_DEV_ROOT/nixpkgs -A eduke32
warning: you did not specify `--add-root'; the result might be removed by the garbage collector
bash: /nix/store/rgj23n50svi8vrmrmjmjhrabnviq3ki6-eduke32-20130303-3542/lib/eduke32-20130303-3542/gdk-pixbuf/loaders.cache: Permission denied
closeNest: command not found
```

My development branch has a base commit of 562f937d2123d98d200e8b62bc0c41a5c69843c6

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2707
