From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld on MacOS X 10.9 doesn't accept -E and -rpath options anymore
Date: Wed, 06 Nov 2013 14:04:42 +0000
Message-ID: <1157.c27875302@nixpkgs.nixlore.dev>
In-Reply-To: <1157@nixpkgs.nixlore.dev>
References: <1157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1157#issuecomment-27875302
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, my mistake. I misspelled the name of the configure option. Here is a [corrected patch](https://github.com/peti/nixpkgs/commit/9929a94c44891971c6acf411cc2218a21e6c6f0c.patch) that should work better. Sorry!
