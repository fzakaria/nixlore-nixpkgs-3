From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 47 (master)
Date: Sat, 22 Sep 2018 06:39:13 +0000
Message-ID: <47121.c423721380@nixpkgs.nixlore.dev>
In-Reply-To: <47121@nixpkgs.nixlore.dev>
References: <47121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47121#issuecomment-423721380
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `CVE-2018-14394` and `CVE-2018-14395` in ffmpeg, it looks like these fixes are included in the ffmpeg 3.4.4 release?  I'm possibly reading this wrong, but:

- [`CVE-2018-14394`](https://nvd.nist.gov/vuln/detail/CVE-2018-14394) links to [this commit](https://github.com/FFmpeg/FFmpeg/commit/3a2d21bc5f97aa0161db3ae731fc2732be6108b8), which was cherry-picked into the 3.4 branch [here](https://github.com/FFmpeg/FFmpeg/commit/20ad61ffb7b0fc72d17b5c21035eb85a698ac64b) and should be in 3.4.4.
- [`CVE-2018-14395`](https://nvd.nist.gov/vuln/detail/CVE-2018-14395) links to [this commit](https://github.com/FFmpeg/FFmpeg/commit/fa19fbcf712a6a6cc5a5cfdc3254a97b9bce6582), which was cherry-picked into the 3.4 branch [here](https://github.com/FFmpeg/FFmpeg/commit/2b8d4f6f0186b3ed0b223f665d32c36ed887149e), and should be in 3.4.4.

You can confirm that both of those fixes are present in the [given release tag here](https://github.com/FFmpeg/FFmpeg/commits/n3.4.4).
