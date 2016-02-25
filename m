From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sw-raid: make mdmon start from initrd
Date: Thu, 25 Feb 2016 19:07:00 +0000
Message-ID: <13447.c188933773@nixpkgs.nixlore.dev>
In-Reply-To: <13447@nixpkgs.nixlore.dev>
References: <13447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13447#issuecomment-188933773
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `mdmon` [is systemd-aware](https://github.com/neilbrown/mdadm/blob/master/mdmon.c#L304). BTW @kklas, do we need other services such as `mdadm-last-resort`, `mdadm-grow-continue` or `mdmonitor`? See https://github.com/neilbrown/mdadm/tree/master/systemd
