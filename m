From: "rhokue" <rhokue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R: Sys.which function fails
Date: Thu, 04 Apr 2019 23:56:37 +0000
Message-ID: <58963.c480103716@nixpkgs.nixlore.dev>
In-Reply-To: <58963@nixpkgs.nixlore.dev>
References: <58963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58963#issuecomment-480103716
X-GitHub-Login: rhokue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Here](https://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/statistics.scm?id=v0.16.0-4337-gd8bead6c5d#n337) is how R is packaged for purely-functional Guix package manager (which is very advanced with packaging R and its libraries). Could be interesting and inspiring for a solution but in fact I don't see anything refering to `which` except that it's an input dependency.
