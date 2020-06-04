From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 84: zip-3.0: 1 advisory
Date: Thu, 04 Jun 2020 11:50:23 +0000
Message-ID: <88417.c638799378@nixpkgs.nixlore.dev>
In-Reply-To: <88417@nixpkgs.nixlore.dev>
References: <88417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88417#issuecomment-638799378
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ckauhaus Fine with we, just ensure the Discourse-Thread is linked here/and or in a new GitHub-issue.
I think this is not only about reducing noise but also about documentation and traceability of issues added to the whitelists. Keeping this as close to the actual package definitions is important imho and is also the way Yocto does this, see [their presentation](https://wiki.yoctoproject.org/wiki/images/5/58/Yocto_Summit_Lyon_Day1_2019.pdf), slide 69 onward. This presentation also mentions their use of [SRTool](https://git.yoctoproject.org/cgit/cgit.cgi/srtool) for keeping track of CVEs, while [Debian](https://security-tracker.debian.org/tracker/) and [Ubuntu](https://git.launchpad.net/ubuntu-cve-tracker) use a Git based approach and [Arch](https://security.archlinux.org/) has a homegrown solution. Nixos definitely needs something like https://security.nixos.org - but that discussion needs to be done on Discourse followed by an RFC.
