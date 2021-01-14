From: "tchebb" <tchebb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disabling pulseaudio headphone mic boost
Date: Thu, 14 Jan 2021 06:01:07 +0000
Message-ID: <24184.c759946517@nixpkgs.nixlore.dev>
In-Reply-To: <24184@nixpkgs.nixlore.dev>
References: <24184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24184#issuecomment-759946517
X-GitHub-Login: tchebb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kernel bug that necessitated this workaround has been fixed since Linux 5.7, so no PulseAudio config changes should be needed anymore. See my explanation of the issue [here](https://unix.stackexchange.com/a/581386/406766).
