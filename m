From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt5: 5.12.7 -> 5.14.2
Date: Wed, 29 Jul 2020 12:00:30 +0000
Message-ID: <84232.c665622370@nixpkgs.nixlore.dev>
In-Reply-To: <84232@nixpkgs.nixlore.dev>
References: <84232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84232#issuecomment-665622370
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The deepin packages (specifically deepin.dde-api) don't build on master, so I couldn't check if this breaks anything. If there are no active maintainers I think we should probably put a eval warning in place to inform users that their package needs some help.
> (CC @romildo)

I have been updating the deepin packages to current releases (see the draft PR https://github.com/NixOS/nixpkgs/pull/92625), but they have shown buggy. Also packaging deepin has shown very difficult because it relies very much on FHS compliant files that should be fixed for NixOS.
