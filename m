From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bemenu: 0.1.0 -> 0.3.0
Date: Mon, 30 Dec 2019 13:38:32 +0000
Message-ID: <76676.c569681403@nixpkgs.nixlore.dev>
In-Reply-To: <76676@nixpkgs.nixlore.dev>
References: <76676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76676#issuecomment-569681403
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there is still some issues with this package like you reported here: [#60661 (comment)](https://github.com/NixOS/nixpkgs/pull/60661#issuecomment-569542225)

For some reason I wasn't able to reproduce that. Might have had to do with `fonts.enableDefaultFonts` though that shouldn't have been a problem as `programs.sway.enable` was set to `true`.
