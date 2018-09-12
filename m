From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elf-header: Init at <libc version>
Date: Wed, 12 Sep 2018 21:28:03 +0000
Message-ID: <46574.c420804002@nixpkgs.nixlore.dev>
In-Reply-To: <46574@nixpkgs.nixlore.dev>
References: <46574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46574#issuecomment-420804002
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any way to tell how to reproduce that eval failure? It looks like a darwin eval error, but it's in a package that isn't buildable on Darwin anyways. I suppose to work around that is why I put in the `assert`s I removed in the first place, but I now need a better solution.
