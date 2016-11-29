From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keras: 1.0.3 -> 1.1.1
Date: Tue, 29 Nov 2016 21:53:46 +0000
Message-ID: <20798.c263711602@nixpkgs.nixlore.dev>
In-Reply-To: <20798@nixpkgs.nixlore.dev>
References: <20798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20798#issuecomment-263711602
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be possible to create a "virtual" package theano with a boolean property gpuSupport? Right now, Keras pulls in the Keras package without GPU support.

The idiomatic solution is to simply pass the variant you want (it only "pulls in" the non-GPU variant because that's the one that happens to be bound to that name).
