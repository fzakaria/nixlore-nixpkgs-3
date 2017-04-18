From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 17.03 fails to boot the installer
Date: Tue, 18 Apr 2017 11:53:19 +0000
Message-ID: <24923.c294804907@nixpkgs.nixlore.dev>
In-Reply-To: <24923@nixpkgs.nixlore.dev>
References: <24923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24923#issuecomment-294804907
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you use the same USB stick / whatever for both images? Given that others (+ tests on hydra) report it working, it sounds like there's some kernel module missing from the initrd for you.
