From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 47 (release-18.09)
Date: Thu, 01 Nov 2018 21:20:28 +0000
Message-ID: <47122.c435191345@nixpkgs.nixlore.dev>
In-Reply-To: <47122@nixpkgs.nixlore.dev>
References: <47122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47122#issuecomment-435191345
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE-2018-7263 in libmad is a [duplicate of CVE-2017-11552 for libao](https://security-tracker.debian.org/tracker/CVE-2018-7263). Doesn't seem to be fixed upstream and [doesn't look to be reproducible](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=870608). Not actionable for now.
