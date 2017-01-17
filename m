From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xf86-video-intel: release is very old and possibly incompatible with current kernel; consider building from git?
Date: Tue, 17 Jan 2017 22:29:59 +0000
Message-ID: <21953.c273321410@nixpkgs.nixlore.dev>
In-Reply-To: <21953@nixpkgs.nixlore.dev>
References: <21953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21953#issuecomment-273321410
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[ArchWiki](https://wiki.archlinux.org/index.php/intel_graphics#Installation) says that Debian and Ubuntu do the same thing, but warns that Chromium might have problems with modesetting driver. Probably we want to both update Intel to git version (I see Arch has it, for example) and make `xf86-video-modesetting` the new default for Intel users.
