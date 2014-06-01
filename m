From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium plugins are broken
Date: Sun, 01 Jun 2014 11:31:12 +0000
Message-ID: <2799.c44775404@nixpkgs.nixlore.dev>
In-Reply-To: <2799@nixpkgs.nixlore.dev>
References: <2799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2799#issuecomment-44775404
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, all that looks kind of normal. It's normal to be getting lots of ENOENTs, as long as eventually the file is found. You'll see that it's trying a bunch of different paths for the same files.

It's also processing some google talk files, so it seems that it does find the plugin, it just doesn't activate it. Are there any messages about plugins when you run chromium from the command line?
