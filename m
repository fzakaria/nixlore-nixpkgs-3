From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add and enable Bolt to support Thunderbolt 3 settings in GNOME
Date: Tue, 19 Feb 2019 11:32:07 +0000
Message-ID: <56046.c465094857@nixpkgs.nixlore.dev>
In-Reply-To: <56046@nixpkgs.nixlore.dev>
References: <56046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56046#issuecomment-465094857
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two small notes:
- This probably needs the package (new) and module (new) labels, in addition to module (update).
- Looks like [KDE is also working on using bolt](https://phabricator.kde.org/D19011) in Plasma, if anyone wants to follow that and make sure the NixOS module gets updated when appropriate.
