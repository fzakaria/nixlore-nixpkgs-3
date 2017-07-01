From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TeX Live: `mptopdf` is broken
Date: Sat, 01 Jul 2017 09:35:27 +0000
Message-ID: <24343.c312421887@nixpkgs.nixlore.dev>
In-Reply-To: <24343@nixpkgs.nixlore.dev>
References: <24343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24343#issuecomment-312421887
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't noticed this ticket; it should be OK now on both master and 17.03.

These ugly pseudo-shebangs are now detected and wrapped by `perl -w` instead of bash.
