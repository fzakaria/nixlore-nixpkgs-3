From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muse: Use wrapQtAppsHook
Date: Thu, 12 Dec 2019 11:44:02 +0000
Message-ID: <75405.c564973207@nixpkgs.nixlore.dev>
In-Reply-To: <75405@nixpkgs.nixlore.dev>
References: <75405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75405#issuecomment-564973207
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We were using `wrapQtAppsHook` to a great effect before this whole `mkDerivation` kerfuffle, the build should still work without the debug flag, so IMO it is better not to carry out an action we will need to undo soon.
