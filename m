From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jetbrains.*: 2019.1.3 -> 2019.2 (mostly); jetbrainsjdk: 11.0.2b164 -> 11.0.3b360.2
Date: Sat, 03 Aug 2019 10:43:59 +0000
Message-ID: <65383.c517915179@nixpkgs.nixlore.dev>
In-Reply-To: <65383@nixpkgs.nixlore.dev>
References: <65383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65383#issuecomment-517915179
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates for datagrip and ruby-mine which were meanwhile released are in #65837. As a further improvement for another PR, I am thinking of removing the jbr directory from all jetbrains tools, not just webstorm. It will save ~130 MB for each package where it is now uselessly present.
