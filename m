From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python improvement: import all modules after the build is finished
Date: Sat, 13 Aug 2016 09:15:52 +0000
Message-ID: <3821.c239611507@nixpkgs.nixlore.dev>
In-Reply-To: <3821@nixpkgs.nixlore.dev>
References: <3821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3821#issuecomment-239611507
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to be able to turn it off also because otherwise also OS-specific modules would be imported (https://github.com/NixOS/nixpkgs/issues/14849).
