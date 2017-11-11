From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdupes: init at 1.8
Date: Sat, 11 Nov 2017 14:41:24 +0000
Message-ID: <26920.c343669785@nixpkgs.nixlore.dev>
In-Reply-To: <26920@nixpkgs.nixlore.dev>
References: <26920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26920#issuecomment-343669785
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@romildo can you make this PR only about `jdupes: init at 1.8` ?

`fdupes` should not be deprecated yet. Its [former home](https://code.google.com/archive/p/fdupes/) on Google Code has moved to a [GH repo](https://github.com/adrianlopezroche/fdupes) and there has been new dev since.
People might be using it in shell scripts and such and the two tools are not interchangeable (different options). So let's keep both in nixpkgs. :)
