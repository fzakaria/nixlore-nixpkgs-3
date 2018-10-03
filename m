From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.typing-booster-unwrapped: 2.1.1 -> 2.1.2
Date: Wed, 03 Oct 2018 17:53:59 +0000
Message-ID: <47786.c426733817@nixpkgs.nixlore.dev>
In-Reply-To: <47786@nixpkgs.nixlore.dev>
References: <47786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47786#issuecomment-426733817
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47786&attempt_id=03bbadfa-62fc-4c92-a673-50c293b49320)

Attempted: ibus-engines.typing-booster-unwrapped

Partial log (click to expand)
```
Wrapping program /nix/store/las1ml48skmzp8nyzn9mwhccsq6l7mi9-ibus-typing-booster-2.1.2/libexec/ibus-engine-typing-booster
shrinking RPATHs of ELF executables and libraries in /nix/store/las1ml48skmzp8nyzn9mwhccsq6l7mi9-ibus-typing-booster-2.1.2
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/las1ml48skmzp8nyzn9mwhccsq6l7mi9-ibus-typing-booster-2.1.2/libexec  /nix/store/las1ml48skmzp8nyzn9mwhccsq6l7mi9-ibus-typing-booster-2.1.2/bin
patching script interpreter paths in /nix/store/las1ml48skmzp8nyzn9mwhccsq6l7mi9-ibus-typing-booster-2.1.2
/nix/store/las1ml48skmzp8nyzn9mwhccsq6l7mi9-ibus-typing-booster-2.1.2/libexec/.ibus-engine-typing-booster-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/las1ml48skmzp8nyzn9mwhccsq6l7mi9-ibus-typing-booster-2.1.2/libexec/.ibus-setup-typing-booster-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/las1ml48skmzp8nyzn9mwhccsq6l7mi9-ibus-typing-booster-2.1.2/bin/.emoji-picker-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/las1ml48skmzp8nyzn9mwhccsq6l7mi9-ibus-typing-booster-2.1.2...
/nix/store/las1ml48skmzp8nyzn9mwhccsq6l7mi9-ibus-typing-booster-2.1.2
```
