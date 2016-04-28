From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: can't cross compile
Date: Thu, 28 Apr 2016 20:31:45 +0000
Message-ID: <14664.c215553492@nixpkgs.nixlore.dev>
In-Reply-To: <14664@nixpkgs.nixlore.dev>
References: <14664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14664#issuecomment-215553492
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On normal compilation that feature works well. For now it should be easiest for you to e.g. remove that `separateDebugInfo` flag or some work-around like suggested above, until someone fixes it with cross-building.

When a build fails, typically there's little sense in "forcing it to succeed", so I don't think there's any command for that.
