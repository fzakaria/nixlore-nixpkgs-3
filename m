From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hylafaxplus: 5.6.1 -> 7.0.0
Date: Fri, 19 Apr 2019 14:35:08 +0000
Message-ID: <59540.c484914844@nixpkgs.nixlore.dev>
In-Reply-To: <59540@nixpkgs.nixlore.dev>
References: <59540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59540#issuecomment-484914844
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested in VirtualBox
- spool area ok
- sending and receiving faxes works (tested with iaxmodem via asterisk and with physical modem conexant-1.0)
- not tested due to lack of infrastructure: snpp, ssl fax (new feature), email notifications. However, I can confirm that notification scripts are called.

Release notes: https://hylafax.sourceforge.io/news/7.0.0.php
Besides the biggest new feature "ssl fax" there are apparently only few changes.

I haven't observed any regression. I recommend merging the pull request.

Thanks @r-ryantm for this splendid service.
