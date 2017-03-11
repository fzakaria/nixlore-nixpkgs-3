From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] albert: fix #23710
Date: Sat, 11 Mar 2017 13:40:20 +0000
Message-ID: <23745.c285867330@nixpkgs.nixlore.dev>
In-Reply-To: <23745@nixpkgs.nixlore.dev>
References: <23745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23745#issuecomment-285867330
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may be better to edit the source code to include `$out/lib` to the directories albert uses to search for plugins. See https://github.com/NixOS/nixpkgs/issues/23710#issuecomment-285867098.
