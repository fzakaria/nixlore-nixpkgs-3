From: "phi-gamma" <phi-gamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Merge pull request #77608 from phi-gamma/olm-remove-typing
Date: Mon, 13 Jan 2020 13:25:48 +0000
Message-ID: <77608.c573662076@nixpkgs.nixlore.dev>
In-Reply-To: <77608@nixpkgs.nixlore.dev>
References: <77608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77608#issuecomment-573662076
X-GitHub-Login: phi-gamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skimming the other users of libolm I couldn’t figure out whether
they still supported py2 so I made *typing* depend on py2 as
per your suggestion.
