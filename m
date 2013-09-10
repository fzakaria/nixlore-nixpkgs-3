From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dwarf-fortress does not run
Date: Tue, 10 Sep 2013 11:48:00 +0000
Message-ID: <710.c24153597@nixpkgs.nixlore.dev>
In-Reply-To: <710@nixpkgs.nixlore.dev>
References: <710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/710#issuecomment-24153597
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My tip is that there's some ABI incompatibility. We usually don't much care due to our pure setup of mostly source-built packages. For example, are you sure it's compatible with libpng-1.6.*? (That's the current default on all major branches.)
