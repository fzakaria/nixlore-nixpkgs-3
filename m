From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Use_EnvironmentFile_instead_of_Environment_in_s?= =?utf-8?q?ystemd_units._Closes_#=E2=80=A6?=
Date: Wed, 01 Mar 2017 18:23:25 +0000
Message-ID: <23337.c283424957@nixpkgs.nixlore.dev>
In-Reply-To: <23337@nixpkgs.nixlore.dev>
References: <23337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23337#issuecomment-283424957
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/systemd/systemd/blob/b965427b59a6912a46e1cdb26b732d3ea396b332/src/basic/fileio.c#L302 - doesn't look like there's a limit so the spillover solution should work.

Off-topic: The systemd parsing code looks quite scary, I really wish it wasn't c ...
