From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vte: ensure bash vte snippet appears first
Date: Fri, 23 Aug 2019 14:58:03 +0000
Message-ID: <67351.c524347644@nixpkgs.nixlore.dev>
In-Reply-To: <67351@nixpkgs.nixlore.dev>
References: <67351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67351#issuecomment-524347644
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd check, but it looks like that module orders things differently.

Checked, setting things in `promptInit` for zsh didn't appear to be overridden.
