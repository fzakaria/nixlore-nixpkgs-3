From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Sat, 03 Feb 2018 00:18:41 +0000
Message-ID: <34387.c362749181@nixpkgs.nixlore.dev>
In-Reply-To: <34387@nixpkgs.nixlore.dev>
References: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387#issuecomment-362749181
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could do `stat` for a few files in `/tmp` and in `/nix/store` and look at granularity of the values.

My system has quite fine-grained timestamps, it seems.
