From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VLC segfaults on opening of a file
Date: Sun, 26 Aug 2018 03:11:01 +0000
Message-ID: <45508.c416010646@nixpkgs.nixlore.dev>
In-Reply-To: <45508@nixpkgs.nixlore.dev>
References: <45508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45508#issuecomment-416010646
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What you can do is use a clone of this repo with `git bisect` to figure out which commit caused the problem. You already have a bad commit, but you'll need to find a good one manually. Once you have those you can use `git bisect` with `cvlc [file]` as your test. That would help automate the process.
