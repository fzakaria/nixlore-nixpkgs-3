From: "xantoz" <xantoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt512: patch qtwebengine against CVE-2019-5786
Date: Sun, 17 Mar 2019 18:11:01 +0000
Message-ID: <57526.c473690740@nixpkgs.nixlore.dev>
In-Reply-To: <57526@nixpkgs.nixlore.dev>
References: <57526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57526#issuecomment-473690740
X-GitHub-Login: xantoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the merge.
I'd just like to point out that qt-5.12.2 has been released since, which fixes this and some other bugs/CVEs in qtwebengine:  https://code.qt.io/cgit/qt/qtwebengine.git/tree/dist/changes-5.12.2/?h=v5.12.2
