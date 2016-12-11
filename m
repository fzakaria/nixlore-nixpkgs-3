From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cjdns can't create keys in /etc
Date: Sun, 11 Dec 2016 11:17:04 +0000
Message-ID: <21038.c266276228@nixpkgs.nixlore.dev>
In-Reply-To: <21038@nixpkgs.nixlore.dev>
References: <21038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21038#issuecomment-266276228
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I guess it doesn't pertain to fs isolation options; then you need to change `ProtectSystem = "full"` to `true` (or `false`).
