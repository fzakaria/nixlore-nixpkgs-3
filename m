From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grub should check if kernel/initrd/init exist while generating the grub.cfg
Date: Thu, 01 Sep 2016 09:00:57 +0000
Message-ID: <17531.c244019263@nixpkgs.nixlore.dev>
In-Reply-To: <17531@nixpkgs.nixlore.dev>
References: <17531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17531#issuecomment-244019263
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a comment: `240     # FIXME: should use grub-mkconfig.`. I think that could might help in the long term, as GRUB probably has more battle-tested code e.g. for the "figure out what the device for boot mountpoint is" part.

As a bonus, that could bring the "autodetect other operating systems" functionality.
