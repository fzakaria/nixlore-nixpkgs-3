From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-bin: 45.0.2 -> 46.0
Date: Tue, 26 Apr 2016 15:04:32 +0000
Message-ID: <15008.c214775291@nixpkgs.nixlore.dev>
In-Reply-To: <15008@nixpkgs.nixlore.dev>
References: <15008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15008#issuecomment-214775291
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not desirable to have Firefox depend on _both_ GTK 2 and 3. And yes, GTK 2 is our default, but we could change that for 16.09 (but only if stuff like consistent theming in KDE works).
