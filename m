From: "mtreca" <mtreca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fonts: provide opentype files for X11 bitmap fonts
Date: Fri, 17 Jan 2020 14:01:03 +0000
Message-ID: <75160.c575637148@nixpkgs.nixlore.dev>
In-Reply-To: <75160@nixpkgs.nixlore.dev>
References: <75160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75160#issuecomment-575637148
X-GitHub-Login: mtreca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@multun I think that the `fonttofsnt` package messes up foundry names when converting bdf/pcf fonts. You could try exactly matching the font name using `fc-match` but in my experience it is better to keep a single version of your font on your system.
