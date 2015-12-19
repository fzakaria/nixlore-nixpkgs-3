From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Benchmark NixOS configurations against CIS guidelines
Date: Sat, 19 Dec 2015 07:05:32 +0000
Message-ID: <11790.c165956087@nixpkgs.nixlore.dev>
In-Reply-To: <11790@nixpkgs.nixlore.dev>
References: <11790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11790#issuecomment-165956087
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the "tests" will be problematic &ndash; example found by quick skim: _1.1.4 Set noexec option for /tmp Partition_ &ndash; I believe that would break building of many packages in the default configuration (that uses `/tmp/` to build in), but I suppose such things can be sacrificed in secure systems...
