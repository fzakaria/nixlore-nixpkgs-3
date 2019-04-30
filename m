From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.2.3 -> 1.2.8
Date: Tue, 30 Apr 2019 19:31:39 +0000
Message-ID: <56390.c488084713@nixpkgs.nixlore.dev>
In-Reply-To: <56390@nixpkgs.nixlore.dev>
References: <56390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56390#issuecomment-488084713
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ##### Yet to look at [org.freedesktop.fwupd.metainfo.xml](https://github.com/hughsie/fwupd/blob/master/data/org.freedesktop.fwupd.metainfo.xml) [](/hughsie/fwupd/blob/HEAD@{2019-04-30T18:57:49Z}/data/org.freedesktop.fwupd.metainfo.xml) in detail, but this really needs to be merged soon

I just scanned it quickly and found the following possible integration issues:

> * Allow the fwupdmgr tool to modify the daemon config
> * Use Plymouth when updating offline firmware
