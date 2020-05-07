From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enhanced support for Gerbil, Gambit
Date: Thu, 07 May 2020 22:44:52 +0000
Message-ID: <86843.c625534190@nixpkgs.nixlore.dev>
In-Reply-To: <86843@nixpkgs.nixlore.dev>
References: <86843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86843#issuecomment-625534190
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK. I am done tweaking the build.

I factored the package updates and the new package out of the build updates as such. I may update packages further (especially as a Gerbil release is looming) but I'm satisfied with this if you are.

The only thing is whether it's worth renaming gerbil-utils to gerbil-utils-unstable considering that there might not be a stable version for some time.
