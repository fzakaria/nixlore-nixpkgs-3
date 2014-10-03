From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/install-grub.pl: handle being given a partition device file
Date: Fri, 03 Oct 2014 19:24:11 +0000
Message-ID: <4310.c57842214@nixpkgs.nixlore.dev>
In-Reply-To: <4310@nixpkgs.nixlore.dev>
References: <4310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4310#issuecomment-57842214
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens: Oh, I didn't think/know about chain loading... I assumed if GRUB couldn't install on an ext4 partition, it couldn't install on any :-) So what filesytems do support this?

From my (very) limited research, most info about chain loading is about loading MS Windows. AFAIU, this use case would still be supported even after this PR, right?

@wkennington: I am open to the idea, but I don't find the name "containsDevices" nearly as intuitive as the current "device".
