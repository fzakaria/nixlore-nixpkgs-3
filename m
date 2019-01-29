From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OverlayFS broken on NixOS Kernel 4.19 and 4.20
Date: Tue, 29 Jan 2019 16:15:03 +0000
Message-ID: <54509.c458602079@nixpkgs.nixlore.dev>
In-Reply-To: <54509@nixpkgs.nixlore.dev>
References: <54509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54509#issuecomment-458602079
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I can confirm the issue. Pretty much all my docker containers are broken after the recent channel update to 19.03pre166987.bc41317e243 a.k.a. nixos-unstable.
