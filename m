From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: No need to hack around broken patchShebangs anymore
Date: Tue, 11 Sep 2018 20:37:51 +0000
Message-ID: <46542.c420417044@nixpkgs.nixlore.dev>
In-Reply-To: <46542@nixpkgs.nixlore.dev>
References: <46542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46542#issuecomment-420417044
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So by the "principle of least authority" I'm usually cautious about adding auto deps. It complicates bootstrapping (c.f. `crossLibcStdenv` for building libc) too. But I'd be OK with it as part of a `strictDeps` transition or something.
