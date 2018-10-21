From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaosd: init at 0.2.7-9-g177589f
Date: Sun, 21 Oct 2018 15:47:15 +0000
Message-ID: <48338.c431679717@nixpkgs.nixlore.dev>
In-Reply-To: <48338@nixpkgs.nixlore.dev>
References: <48338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48338#issuecomment-431679717
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgive my question, but since this library is unmaintained and already legacy (last commit in 2011), is it really worth adding it to \<nixpkgs\> now?

If you have a private use for it, you could build it locally and push it on [Cachix](https://cachix.org/).
Or maybe you intended to package something later that would depend on this?

I'm genuinely curious here, not trying to imply this should be turned down just because it's old
(although _it is quite old_ :panda_face: )
