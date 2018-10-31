From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networkd cannot match interface types
Date: Wed, 31 Oct 2018 16:54:31 +0000
Message-ID: <49534.c434764774@nixpkgs.nixlore.dev>
In-Reply-To: <49534@nixpkgs.nixlore.dev>
References: <49534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49534#issuecomment-434764774
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, the updated udev rule files are shipped within the systemd package:

```
${udev}/lib/udev/rules.d/80-net-setup-link.rules
```
should do the trick
