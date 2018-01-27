From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 34 (master)
Date: Sat, 27 Jan 2018 02:13:58 +0000
Message-ID: <34297.c360952040@nixpkgs.nixlore.dev>
In-Reply-To: <34297@nixpkgs.nixlore.dev>
References: <34297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34297#issuecomment-360952040
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ckauhaus We don't have to fix the coreutils vulnerability. We're already protected by having the sysctl `fs.protected_symlinks=1` by default. [Debian is also not fixing it](https://security-tracker.debian.org/tracker/CVE-2017-18018).
