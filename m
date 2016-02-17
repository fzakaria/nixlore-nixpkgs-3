From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: fix references to gettext in bash scripts
Date: Wed, 17 Feb 2016 10:36:39 +0000
Message-ID: <13053.c185146124@nixpkgs.nixlore.dev>
In-Reply-To: <13053@nixpkgs.nixlore.dev>
References: <13053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13053#issuecomment-185146124
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/nix/store/05fbja9p8wcdw36l7754wpvg9biiwm7v-git-2.7.0/libexec/git-core/git-rebase: line 62: gettext: command not found
/nix/store/05fbja9p8wcdw36l7754wpvg9biiwm7v-git-2.7.0/libexec/git-core/git-rebase: line 569: gettext: command not found
/nix/store/05fbja9p8wcdw36l7754wpvg9biiwm7v-git-2.7.0/libexec/git-core/git-rebase: line 613: gettext: command not found

/nix/store/2zzg75k3ici045nncdzf5xdwxia2cc7a-gettext-0.19.6/bin/gettext.sh: line 89: gettext: command not found
/nix/store/2zzg75k3ici045nncdzf5xdwxia2cc7a-gettext-0.19.6/bin/gettext.sh: line 89: envsubst: command not found
/nix/store/2zzg75k3ici045nncdzf5xdwxia2cc7a-gettext-0.19.6/bin/gettext.sh: line 89: envsubst: command not found
```

I hadn't noticed it before because gettext was installed
