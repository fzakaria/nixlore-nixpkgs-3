From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] msbuild: init at 16.3
Date: Wed, 07 Aug 2019 10:18:30 +0000
Message-ID: <66134.c519036102@nixpkgs.nixlore.dev>
In-Reply-To: <66134@nixpkgs.nixlore.dev>
References: <66134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66134#issuecomment-519036102
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 The wrapper must be a shell script, though, right? I cannot wrap a .net dll in another dll.

My problem is that Rider needs to be given a MSBuild.dll, if I give it a shell script, it screams

>  Cannot open assembly '/nix/store/sn4h4a3qbp11yng2621yqzk16blvn6bw-msbuild-16.3+xamarinxplat.2019.07.26.14.57/bin/msbuild': File does not contain a valid CIL image.
