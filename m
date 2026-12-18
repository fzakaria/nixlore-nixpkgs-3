From: "damhiya" <damhiya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] kime: 3.1.1 -> 3.2.0
Date: Fri, 18 Dec 2026 17:38:20 +0000
Message-ID: <577828.c7848436045@nixpkgs.nixlore.dev>
In-Reply-To: <577828@nixpkgs.nixlore.dev>
References: <577828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577828#issuecomment-7848436045
X-GitHub-Login: damhiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/604309 fixes dynamic linking issue of `kime-wayland` for 3.2.0 that does not exists in 3.1.1, so I propose reworking this backporting pr after https://github.com/NixOS/nixpkgs/pull/604309 getting merged.
