From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CODEOWNERS: exclude lib/maintainers.nix
Date: Thu, 16 Nov 2017 20:25:55 +0000
Message-ID: <31534.c345051894@nixpkgs.nixlore.dev>
In-Reply-To: <31534@nixpkgs.nixlore.dev>
References: <31534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31534#issuecomment-345051894
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cobw3b I wasn't sure that the trick with @ghost would actually work but #31755 and #31757 verified this. I'll open a new PR to ignore `lib/licenses.nix` as well.
