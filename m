From: "wmapp" <wmapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sct: Updated sha256 in default.nix
Date: Fri, 22 Jul 2016 12:32:08 +0000
Message-ID: <17163.c234531491@nixpkgs.nixlore.dev>
In-Reply-To: <17163@nixpkgs.nixlore.dev>
References: <17163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17163#issuecomment-234531491
X-GitHub-Login: wmapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The program is feature complete. 
The short story is that the author was using redshift only to change the screen temperature, but wanted a slimmer approach because redshift pulled in a lot of dependencies on his system. (Backstory here: http://www.tedunangst.com/flak/post/sct-set-color-temperature).

As for the checksum change, I'm unsure what changed. I'd guess he maybe did a code-cleanup or perhaps added the public domain notice in the source code - causing the checksum to change. Surely it would have been preferred if it was versioned, however, I'd vote for this to be treated as an exception and I would not expect the code to change again.
