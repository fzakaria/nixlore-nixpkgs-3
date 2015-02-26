From: "acertain" <acertain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Stop writing to obsolete /proc/sys/kernel/hotplug
Date: Thu, 26 Feb 2015 16:14:31 +0000
Message-ID: <6282.c76206815@nixpkgs.nixlore.dev>
In-Reply-To: <6282@nixpkgs.nixlore.dev>
References: <6282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6282#issuecomment-76206815
X-GitHub-Login: acertain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`CONFIG_UEVENT_HELPER` disables the uevent helper, and also `/proc/sys/kernel/hotplug`, I don't know what version it became available in, but it's in `3.19.0`
