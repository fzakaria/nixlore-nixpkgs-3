From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Use_EnvironmentFile_instead_of_Environment_in_s?= =?utf-8?q?ystemd_units._Closes_#=E2=80=A6?=
Date: Wed, 01 Mar 2017 17:37:41 +0000
Message-ID: <23337.c283412210@nixpkgs.nixlore.dev>
In-Reply-To: <23337@nixpkgs.nixlore.dev>
References: <23337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23337#issuecomment-283412210
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra - yea see my comment on merge. My main worry was having a less-tested path around. Looking at my servers this will add ~200 files + symlinks. If you still prefer the conditional I'll add that.
