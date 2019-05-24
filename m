From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 68: ffmpeg-3.4.6: 2 advisories
Date: Fri, 24 May 2019 23:52:09 +0000
Message-ID: <61953.c495815800@nixpkgs.nixlore.dev>
In-Reply-To: <61953@nixpkgs.nixlore.dev>
References: <61953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61953#issuecomment-495815800
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon inspection, both 3.4.5 and 3.4.6 appear to contain the fix (https://github.com/FFmpeg/FFmpeg/commit/20ad61ffb7b0fc72d17b5c21035eb85a698ac64b) - I think the CVE "affected versions" description is wrong, or rather out of date - written before someone backported the fix to 3.x.
