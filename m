From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspicious-looking gc profiles root in NixOS 18.03
Date: Sat, 25 Aug 2018 18:49:06 +0000
Message-ID: <45626.c415989116@nixpkgs.nixlore.dev>
In-Reply-To: <45626@nixpkgs.nixlore.dev>
References: <45626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45626#issuecomment-415989116
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Configurations look normal. On my 18.03 system `/nix/var/nix/gcroots/profiles` doesn't exist. I have no idea what could have caused this. Maybe it disappears after garbage collecting the system? Worth a try.
