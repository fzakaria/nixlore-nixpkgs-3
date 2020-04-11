From: "neongreen" <neongreen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure size: protobuf depends on C++ compiler
Date: Sat, 11 Apr 2020 14:11:54 +0000
Message-ID: <73919.c612430220@nixpkgs.nixlore.dev>
In-Reply-To: <73919@nixpkgs.nixlore.dev>
References: <73919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73919#issuecomment-612430220
X-GitHub-Login: neongreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last time I checked, on Linux it included `gcc`, which was pretty bad too (130 MB): https://github.com/juspay/fencer/issues/31#issuecomment-535979923. Perhaps it's fixed now.
