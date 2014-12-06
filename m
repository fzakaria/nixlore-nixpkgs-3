From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: youtube-dl missing ffprobe and/or avprobe
Date: Sat, 06 Dec 2014 21:11:23 +0000
Message-ID: <5236.c65914086@nixpkgs.nixlore.dev>
In-Reply-To: <5236@nixpkgs.nixlore.dev>
References: <5236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5236#issuecomment-65914086
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the point of packaging something only half? Either do the work completely, or don't do it at all (or keep it in some developer branch and don't let it loose in a stable release). 

If it is desired to have optional dependencies, then that should be implemented. It's up to the user to decide whether or not he/she wants to make certain optimizations. If you start doing the configuration management already for the user (i.e., not giving any option for configuration management to the user), then the raison d'être of NixOS is null. 

Make it correct first, optimize later. What you are doing is the opposite.
