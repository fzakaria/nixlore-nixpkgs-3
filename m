From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl warning: setting locale failed
Date: Mon, 28 May 2018 17:44:15 +0000
Message-ID: <8398.c392577060@nixpkgs.nixlore.dev>
In-Reply-To: <8398@nixpkgs.nixlore.dev>
References: <8398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8398#issuecomment-392577060
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue and @joepie91 suggestion did not work for me.
Running `nix-env -u \*` fixed a few issues with `grep` and `git grep`, but I still have the `perl` error message which makes `mosh` unusable.

-- Edit:

@joepie91's solution does work, but for reasons which are unknown to me, if it is not installed as part of the profile then this does not work. Just setting the environment variable does not work.
