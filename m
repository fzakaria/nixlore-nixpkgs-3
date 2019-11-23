From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kerberos: port tests to python
Date: Sat, 23 Nov 2019 19:47:06 +0000
Message-ID: <73961.c557827480@nixpkgs.nixlore.dev>
In-Reply-To: <73961@nixpkgs.nixlore.dev>
References: <73961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73961#issuecomment-557827480
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI the last force-push is using format strings (`f"{unit}.service"` instead of `"{}.service".format(unit)"`)
