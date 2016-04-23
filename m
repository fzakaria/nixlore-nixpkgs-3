From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libevent Remove python dependency
Date: Sat, 23 Apr 2016 09:52:45 +0000
Message-ID: <8257.c213704852@nixpkgs.nixlore.dev>
In-Reply-To: <8257@nixpkgs.nixlore.dev>
References: <8257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8257#issuecomment-213704852
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Come to think of it, we can use the multiple-outputs for this - the default dependency should just expose the lib and the dev dependency all the rest. So no removing python etc, just splitting the output.

@domenkozar correct? I've yet to dig into multi-out.
