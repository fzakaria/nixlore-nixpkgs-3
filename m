From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mc: 4.8.20 -> 4.8.21
Date: Tue, 05 Jun 2018 20:34:49 +0000
Message-ID: <41496.c394850866@nixpkgs.nixlore.dev>
In-Reply-To: <41496@nixpkgs.nixlore.dev>
References: <41496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41496#issuecomment-394850866
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41496&attempt_id=104c66b8-645c-466b-a897-9e1c1fcffe01)

Attempted: mc

Partial log (click to expand)
```
/nix/store/vl7dbwkq8ncvjpm4fnynrfj6jvhrdhlf-mc-4.8.21/libexec/mc/ext.d/image.sh: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/vl7dbwkq8ncvjpm4fnynrfj6jvhrdhlf-mc-4.8.21/libexec/mc/ext.d/package.sh: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/vl7dbwkq8ncvjpm4fnynrfj6jvhrdhlf-mc-4.8.21/libexec/mc/ext.d/sound.sh: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/vl7dbwkq8ncvjpm4fnynrfj6jvhrdhlf-mc-4.8.21/libexec/mc/ext.d/video.sh: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/vl7dbwkq8ncvjpm4fnynrfj6jvhrdhlf-mc-4.8.21/libexec/mc/ext.d/doc.sh: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/vl7dbwkq8ncvjpm4fnynrfj6jvhrdhlf-mc-4.8.21/libexec/mc/ext.d/misc.sh: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/vl7dbwkq8ncvjpm4fnynrfj6jvhrdhlf-mc-4.8.21/libexec/mc/ext.d/text.sh: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/vl7dbwkq8ncvjpm4fnynrfj6jvhrdhlf-mc-4.8.21/libexec/mc/ext.d/web.sh: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/vl7dbwkq8ncvjpm4fnynrfj6jvhrdhlf-mc-4.8.21/etc/mc/edit.indent.rc: interpreter directive changed from " /bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/vl7dbwkq8ncvjpm4fnynrfj6jvhrdhlf-mc-4.8.21...
```
