From: "jml" <jml@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to have Haskell executable (or test) depend on binary at runtime
Date: Sun, 24 Jul 2016 19:38:43 +0000
Message-ID: <17226.c234797497@nixpkgs.nixlore.dev>
In-Reply-To: <17226@nixpkgs.nixlore.dev>
References: <17226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17226#issuecomment-234797497
X-GitHub-Login: jml
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: this approach would not work if you have a library that works by executing a command that it assumes is on the `PATH`. I do not currently know a way around that.
