From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CVE-2018-5146 updates (libvorbis & tremor)
Date: Sun, 18 Mar 2018 09:24:32 +0000
Message-ID: <37267.c373983831@nixpkgs.nixlore.dev>
In-Reply-To: <37267@nixpkgs.nixlore.dev>
References: <37267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37267#issuecomment-373983831
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It rebuilds less than 2k jobs on `x86_64-linux` and less than 300 on darwin, so let's merge to master directly, as it's a security fix.
