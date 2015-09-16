From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jitsi: patch RPATHs for missing libraries
Date: Wed, 16 Sep 2015 13:26:17 +0000
Message-ID: <9785.c140741630@nixpkgs.nixlore.dev>
In-Reply-To: <9785@nixpkgs.nixlore.dev>
References: <9785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9785#issuecomment-140741630
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh that's a nice trick.  Then yes, the lib/openjdk/lib/i386 directory
is correct for the 32-bit build.  Branch rebased, the conflict was
only me being added to maintainers.
