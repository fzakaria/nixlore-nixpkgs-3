From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: assertion failed in setuid-wrapper.c:34
Date: Sat, 10 Sep 2016 21:55:20 +0000
Message-ID: <18474.c246144213@nixpkgs.nixlore.dev>
In-Reply-To: <18474@nixpkgs.nixlore.dev>
References: <18474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18474#issuecomment-246144213
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, this prevents the use of `systemctl`, `su`, and `sudo`, which should probably be considered a major bug.
