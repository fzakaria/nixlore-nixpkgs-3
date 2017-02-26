From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfortivpn: 1.2.0 -> 1.3.0
Date: Sun, 26 Feb 2017 20:39:59 +0000
Message-ID: <23215.c282585539@nixpkgs.nixlore.dev>
In-Reply-To: <23215@nixpkgs.nixlore.dev>
References: <23215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23215#issuecomment-282585539
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gilligan my wild guess is that this is a pointer corruption. Is your companies VPN certificate trusted by `AddTrust External CA Root`?
