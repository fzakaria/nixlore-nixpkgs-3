From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesome-4.0: Add optional hicolor-icon-theme for theme support
Date: Fri, 17 Feb 2017 18:44:08 +0000
Message-ID: <22888.c280732635@nixpkgs.nixlore.dev>
In-Reply-To: <22888@nixpkgs.nixlore.dev>
References: <22888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22888#issuecomment-280732635
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think installing a default icon theme is okay by default -- you usually need it anyway. BTW you don't need `hicolor-icon-theme` in `buildInputs` then.
