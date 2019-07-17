From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: switch from debug build type to plain.
Date: Wed, 17 Jul 2019 21:18:06 +0000
Message-ID: <65004.c512572562@nixpkgs.nixlore.dev>
In-Reply-To: <65004@nixpkgs.nixlore.dev>
References: <65004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65004#issuecomment-512572562
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed this when systemd-networkd crashes because of assertions, which are normally disabled in release builds.
