From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt5: 5.12.7 -> 5.14.2
Date: Thu, 21 May 2020 15:32:03 +0000
Message-ID: <84232.c632155138@nixpkgs.nixlore.dev>
In-Reply-To: <84232@nixpkgs.nixlore.dev>
References: <84232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84232#issuecomment-632155138
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a chat with one of the active Quassel contributors and asked them about the master branch. They advised against using it, because there have been breakages on the master branch recently. The release of Quassel 0.14 and 0.13.2 was confirmed for this month by a maintainer on IRC. I found out that most of the Qt5.14-related changes are deprecation warnings, so I tried again to get a working patch and succeeded. I was also able to fix the Falkon build by applying one small patch.
