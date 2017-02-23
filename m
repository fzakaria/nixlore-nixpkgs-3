From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Allow_directories_with_a_default.nix_to_be_impo?= =?utf-8?q?rted_as_an_overlay._Cl=E2=80=A6?=
Date: Thu, 23 Feb 2017 09:16:07 +0000
Message-ID: <23102.c281937646@nixpkgs.nixlore.dev>
In-Reply-To: <23102@nixpkgs.nixlore.dev>
References: <23102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23102#issuecomment-281937646
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp - I'm using parenthesis to force the type to string because that seems to be the preferred style in this module. Also can't use ${} because of the old `string ‘/nix/store/xxx/’ cannot refer to other paths`
