From: "nek0" <nek0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openra: 20180307 -> 20180923
Date: Sun, 30 Sep 2018 17:52:02 +0000
Message-ID: <47545.c425738552@nixpkgs.nixlore.dev>
In-Reply-To: <47545@nixpkgs.nixlore.dev>
References: <47545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47545#issuecomment-425738552
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the scope of this pull request is to bump the version of OpenRA inside the package repository of NixOS, not to fix either the mono runtime or some graphical bug in OpenRA itself. I am neither the maintainer of either of these software solutions nor do I have the required expertise to fix these issues.

Before posting any further bug reports in this pull request, I would recommend using some good old search engine. There are plenty of these at your disposal.

P.S.: After searching for a little while I found a possible fix for your OpenGL Context problem at <https://github.com/OpenRA/OpenRA/issues/10597>.
