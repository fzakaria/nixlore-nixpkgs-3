From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2013-7439: some packages containing copied code might be vulnerable
Date: Thu, 16 Apr 2015 14:02:09 +0000
Message-ID: <7408.c93741881@nixpkgs.nixlore.dev>
In-Reply-To: <7408@nixpkgs.nixlore.dev>
References: <7408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7408#issuecomment-93741881
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please, read the announcements properly. The bug's been fixed long time ago, and neither master nor release-14.12 contain those old libX11 versions.

The only option might be, as they mention, some other packages (they say) contain copies (!) of those sources, which might not have been updated yet, but I know of no such particular case.
