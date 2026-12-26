From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bgrep: init at 0.1.7
Date: Sat, 26 Dec 2026 07:23:34 +0000
Message-ID: <601663.c8087536555@nixpkgs.nixlore.dev>
In-Reply-To: <601663@nixpkgs.nixlore.dev>
References: <601663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601663#issuecomment-8087536555
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not compiling this from the source ? With a proper blood builder ? Eg:https://github.com/polyvariant/blood-nix/

cause blood compiler is not in nixpkgs

it [was](https://github.com/NixOS/nixpkgs/pull/606197) for a brief moment, but it got [reverted](https://github.com/NixOS/nixpkgs/pull/606380) due to a few maintainer complains:
- https://github.com/NixOS/nixpkgs/pull/606197#issuecomment-7990653649
- https://github.com/NixOS/nixpkgs/pull/606197#issuecomment-7991422650
- https://github.com/NixOS/nixpkgs/pull/606197#issuecomment-8022316408
