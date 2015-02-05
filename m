From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Go packages, buildGoPackage
Date: Thu, 05 Feb 2015 16:13:40 +0000
Message-ID: <6119.c73073556@nixpkgs.nixlore.dev>
In-Reply-To: <6119@nixpkgs.nixlore.dev>
References: <6119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6119#issuecomment-73073556
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so I'm going to merge this in a few days, I will do a quick test of all the packages again. That said, if a ported package doesn't work we can always bring the older version back.

Also I think I'm going to add a flag, like `dontInstallSrc` to avoid installing the src for packages where it makes sense to only ship executables.
