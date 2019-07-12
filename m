From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] font-awesome_5: 5.6.3 -> 5.7.2
Date: Fri, 12 Jul 2019 07:29:03 +0000
Message-ID: <55967.c510780492@nixpkgs.nixlore.dev>
In-Reply-To: <55967@nixpkgs.nixlore.dev>
References: <55967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55967#issuecomment-510780492
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should remove font-awesome v4.
They don't support the same glyphs/characters and programs need to be actively converted.
This causes issues, e.g. greshake/i3status-rust#130
