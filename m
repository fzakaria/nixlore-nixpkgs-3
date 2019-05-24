From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Use_EnvironmentFile_instead_of_Environment_in_s?= =?utf-8?q?ystemd_units._Closes_#=E2=80=A6?=
Date: Fri, 24 May 2019 00:23:33 +0000
Message-ID: <23337.c495429642@nixpkgs.nixlore.dev>
In-Reply-To: <23337@nixpkgs.nixlore.dev>
References: <23337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23337#issuecomment-495429642
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the max length has been increased and it doesn't seem to be working we should probably investigate that. I would say this PR is no longer required but instead an investigation into why you are having issues and see if we can reproduce? What is your test case?
