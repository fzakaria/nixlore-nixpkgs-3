From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Freetype 2.5.3; please comment
Date: Tue, 06 May 2014 20:05:15 +0000
Message-ID: <2546.c42351809@nixpkgs.nixlore.dev>
In-Reply-To: <2546@nixpkgs.nixlore.dev>
References: <2546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2546#issuecomment-42351809
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Probably any kind of subpixel rendering is potentially patent-infringing (as agreed on #2020), which is why upstream disables it by default. However, most people don't need to care (surely not within EU), and @edolstra agreed to infringe the patents by default.
- _Some parts_ of infinality has been merged upstream, but that was _before_ our current version.
- The CVE was worrying me for a long time, only now I'm testing infinality ported to 2.5.3 (by bohoomil for Arch). The most complicated part of that are fontconfig issues #2050.
