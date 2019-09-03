From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/81] Vacation PR: multi-paged, styled, searchable docs with wrapper tooling and epubs for NixOS and Nixpkgs
Date: Tue, 03 Sep 2019 21:39:29 +0000
Message-ID: <68020.c527651322@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020#issuecomment-527651322
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

manpages no longer exists on manual attr set:
https://github.com/NixOS/nixpkgs/blob/be8bd43041c834dcb47a11eb43d14cf225604ee2/nixos/modules/misc/documentation.nix#L194

I only see manual, manualHTML, manualHTMLShell
https://github.com/NixOS/nixpkgs/blob/be8bd43041c834dcb47a11eb43d14cf225604ee2/nixos/doc/manual/module.nix#L41
