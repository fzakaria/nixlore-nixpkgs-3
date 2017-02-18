From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen tearing with DRI3 enabled on Intel
Date: Sat, 18 Feb 2017 16:47:29 +0000
Message-ID: <19231.c280857717@nixpkgs.nixlore.dev>
In-Reply-To: <19231@nixpkgs.nixlore.dev>
References: <19231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19231#issuecomment-280857717
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage) Any updates?

It seems like there are already some related upstream issues ([Upstream bug HowTo](https://01.org/linuxgraphics/documentation/how-report-bugs)):
- https://bugs.freedesktop.org/show_bug.cgi?id=97957 (+ [duplicate](https://bugs.freedesktop.org/show_bug.cgi?id=97173))

Would be great if someone could help out over there :smile:

I personally wouldn't switch back to DRI2 but it would probably be worth adding a short comment to the NixOS documentation (like in the [Arch Wiki](https://wiki.archlinux.org/index.php/intel_graphics#DRI3_issues)).
