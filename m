From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Have hydra mark available PRs
Date: Sat, 19 Nov 2016 21:05:30 +0000
Message-ID: <19773.c261739580@nixpkgs.nixlore.dev>
In-Reply-To: <19773@nixpkgs.nixlore.dev>
References: <19773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19773#issuecomment-261739580
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, there's a relatively easy way to find out, e.g. click link https://github.com/NixOS/nixpkgs-channels/commit/c2922a9 and you see a list of channels containing the commit in there. It's not perfect, e.g. this one doesn't show nixos-unstable-small, presumably because it points to exactly the same commit as nixos-unstable ATM. (EDIT: and you get _page not found_ for commits not in any channel yet.)
