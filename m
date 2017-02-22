From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Booting new installation fails
Date: Wed, 22 Feb 2017 10:42:21 +0000
Message-ID: <23050.c281633157@nixpkgs.nixlore.dev>
In-Reply-To: <23050@nixpkgs.nixlore.dev>
References: <23050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23050#issuecomment-281633157
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ndowens nope, read again: The `/boot` directory is _not_ empty with `/dev/sda1` _not_ mounted! That's why I'm asking: While booting, it tells me that `/boot` is not empty, but mounts `/dev/sda1` anyways on it.

I don't know whether this is the error or not, that's why I'm asking whether deleting the contents would yield anything. I cannot see why else it would fail to mount it. On the other hand, it shouldn't matter whether there are things in the directory or not... at least this is what the error message tells me.
