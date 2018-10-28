From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 47 (release-18.09)
Date: Sun, 28 Oct 2018 18:56:04 +0000
Message-ID: <47122.c433731649@nixpkgs.nixlore.dev>
In-Reply-To: <47122@nixpkgs.nixlore.dev>
References: <47122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47122#issuecomment-433731649
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to RH-Errata (https://access.redhat.com/errata/RHSA-2016:2974) the gstreamer issue affects only the package `gstreamer-plugins-bad` and the affected plugin was removed in `0.10.19`. We have actually `1.14.2` in `release-18.09` and `master`. I've checked the source files and the NSF plugin is not listed anymore.
