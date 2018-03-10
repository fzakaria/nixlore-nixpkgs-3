From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: Mark as broken on non-86_64 platforms
Date: Sat, 10 Mar 2018 12:55:27 +0000
Message-ID: <36642.c372027732@nixpkgs.nixlore.dev>
In-Reply-To: <36642@nixpkgs.nixlore.dev>
References: <36642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36642#issuecomment-372027732
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, on my build box `i686-linux` build of `sage` has succeeded. And obviously a _Sage_ thread is not an attractive place that a lot of people would willingly read.

Therefore:

1. Thanks for keeping track of Hydra builds.

2. I have pushed a platform restriction that matches my experience (`["x86_64-linux" "i686-linux"]`).

3. I close this pull request because I have applied a similar change and the discussion is not about `sage` anymore.

4. Please create an issue that there is an `x86_64-linux` gfortran path that Hydra can build and you cannot. I think `gfortran6.cc` is the expression you want to `--check`.
