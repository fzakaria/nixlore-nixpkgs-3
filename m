From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Use_EnvironmentFile_instead_of_Environment_in_s?= =?utf-8?q?ystemd_units._Closes_#=E2=80=A6?=
Date: Wed, 01 Mar 2017 17:33:13 +0000
Message-ID: <23337.c283411000@nixpkgs.nixlore.dev>
In-Reply-To: <23337@nixpkgs.nixlore.dev>
References: <23337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23337#issuecomment-283411000
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this can be made conditional on the length of the string? Otherwise it's going to add a huge number of files to the system closure.
