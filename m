From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hylafaxplus: 7.0.0 -> 7.0.1
Date: Sat, 02 Nov 2019 07:50:57 +0000
Message-ID: <72530.c549020296@nixpkgs.nixlore.dev>
In-Reply-To: <72530@nixpkgs.nixlore.dev>
References: <72530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72530#issuecomment-549020296
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Sending and receiving faxes works.  Sending pdf and text works.  Resending a fax when the connection fails ("cord pulled") works.
* Tested after cherry-picking the commit onto current `nixos-unstable` (`471869c9185fb610e67940a701eb13b1cfb335a4`). hylafaxplus built locally, with sandboxing enabled.
* Tested with iaxmodem and asterisk only (real hardware available but in use).
* *Not* tested other features such as pager support and SSL fax (due to lack of hardware). *Not* tested email notification. However, email notification scripts are called.
* Apparently there are only minor changes, see release notes: https://hylafax.sourceforge.io/news/7.0.1.php

I haven't observed any regressions. Therefore, **I recommend merging this pull request**. At the moment I don't see the need to backport.

Thanks @r-ryantm for your comfortable service.
