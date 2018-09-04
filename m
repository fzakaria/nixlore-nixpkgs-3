From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils is huge
Date: Tue, 04 Sep 2018 08:58:04 +0000
Message-ID: <44936.c418293099@nixpkgs.nixlore.dev>
In-Reply-To: <44936@nixpkgs.nixlore.dev>
References: <44936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44936#issuecomment-418293099
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not installed; the installed libraries are relatively small and would be easy to delete anyway.  What increases the size by a few megabytes is presumably copying the statically linked code in several executables.  EDIT: so unless you see a reason to keep static, my plan (and testing) was to switch to dynamic by default.
