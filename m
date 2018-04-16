From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: osquery fails to build
Date: Mon, 16 Apr 2018 10:17:09 +0000
Message-ID: <38940.c381551167@nixpkgs.nixlore.dev>
In-Reply-To: <38940@nixpkgs.nixlore.dev>
References: <38940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38940#issuecomment-381551167
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, I came quite far: https://github.com/Ma27/nixpkgs/commit/718d46988aaea51307665248533f2861f760918a

Currently failing at 88% as `ld` doesn't fine `daemonclient` and `lvm-internal`. Will investigate how to solve this %)
