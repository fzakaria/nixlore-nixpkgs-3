From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crashplan:Bump version, make it all work, and for good measure adopt the package.
Date: Wed, 03 Feb 2016 20:51:49 +0000
Message-ID: <11909.c179459017@nixpkgs.nixlore.dev>
In-Reply-To: <11909@nixpkgs.nixlore.dev>
References: <11909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11909#issuecomment-179459017
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to use this by merging it into 77f8f35.  When I run `crashplan-desktop` as a normal user, I get:

`mkdir: cannot create directory ‘/var/lib/crashplan’: Permission denied`
`mkdir: cannot create directory ‘/var/lib/crashplan’: Permission denied`
`mkdir: cannot create directory ‘/var/lib/crashplan’: Permission denied`
