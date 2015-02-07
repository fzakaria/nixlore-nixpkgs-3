From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: refactor and add git version
Date: Sat, 07 Feb 2015 12:06:40 +0000
Message-ID: <6213.c73361669@nixpkgs.nixlore.dev>
In-Reply-To: <6213@nixpkgs.nixlore.dev>
References: <6213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6213#issuecomment-73361669
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> libvpx stopped releasing versioned releases over a year ago. I converted the package to use the upstream git repo [...]

Why do you think that particular version is production-quality? The website doesn't [seem](http://www.webmproject.org/code/releases/) they just abandoned making releases, and I don't see any major distros using much beyond the latest release (tried Debian, Fedora, Arch, Ubuntu).
