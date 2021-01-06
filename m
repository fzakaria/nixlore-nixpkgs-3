From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intermittent issue building Krita (4.0.x)
Date: Wed, 06 Jan 2021 13:25:58 +0000
Message-ID: <35359.c755297555@nixpkgs.nixlore.dev>
In-Reply-To: <35359@nixpkgs.nixlore.dev>
References: <35359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35359#issuecomment-755297555
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to happen when `pykrita/kritarunner` is built before `pykrita/plugin`. I've reported it [upstream](https://bugs.kde.org/show_bug.cgi?id=431226). When it's fixed, we should be able to turn on parallel builds again.
