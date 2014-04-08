From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix some USB keyboards not working in initrd shell
Date: Tue, 08 Apr 2014 14:04:15 +0000
Message-ID: <2169.c39851299@nixpkgs.nixlore.dev>
In-Reply-To: <2169@nixpkgs.nixlore.dev>
References: <2169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2169#issuecomment-39851299
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

class is `03` as expected, but the problem here is that it seems to me, there is no way to extract names of those three modules from sysfs, that is, all the devices using them have `usbhid` as driver symlink.
