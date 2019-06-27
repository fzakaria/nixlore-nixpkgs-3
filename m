From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin.dde-control-center: init at 4.10.11
Date: Thu, 27 Jun 2019 00:43:04 +0000
Message-ID: <63822.r254945241@nixpkgs.nixlore.dev>
In-Reply-To: <63822@nixpkgs.nixlore.dev>
References: <63822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63822#pullrequestreview-254945241
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Maybe the following hard coded paths should be fixed:

`/usr/share/dde-control-center.conf` (`$out`) in `src/frame/widgets/utils.h`
`/usr/share/zoneinfo` (`tzdata`) in `src/frame/modules/datetime/timezone_dialog/timezone.cpp`
