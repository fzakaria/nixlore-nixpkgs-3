From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] new package: nfd
Date: Wed, 28 Jan 2015 20:50:00 +0000
Message-ID: <4954.c71913000@nixpkgs.nixlore.dev>
In-Reply-To: <4954@nixpkgs.nixlore.dev>
References: <4954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4954#issuecomment-71913000
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why that line is there. I presume typically one rather wants real `/etc/*` to be read (or have it configurable by an env var or a commandline parameter). BTW, the etc example is installed to `$out/etc` regardless of that line, although I don't know where the config is read from at runtime.
