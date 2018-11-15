From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssh fails with packet_write_wait: Broken pipe after upgrade
Date: Thu, 15 Nov 2018 19:52:21 +0000
Message-ID: <50389.c439168643@nixpkgs.nixlore.dev>
In-Reply-To: <50389@nixpkgs.nixlore.dev>
References: <50389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50389#issuecomment-439168643
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gah, this has got to be related to recent problems I've been having too.  Regardless, I just found this:

* https://bbs.archlinux.org/viewtopic.php?id=239961
* https://bbs.archlinux.org/viewtopic.php?id=239982

and many other similar threads/reports-- does setting IPQoS as suggested help your problem? And bonus question: is vmware in any way related to your setup? It shouldn't be for me but that seems bugged or something.
