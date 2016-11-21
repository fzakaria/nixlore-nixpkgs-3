From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "riak-cs: add to nixpkgs"
Date: Mon, 21 Nov 2016 11:03:09 +0000
Message-ID: <20595.c261907546@nixpkgs.nixlore.dev>
In-Reply-To: <20595@nixpkgs.nixlore.dev>
References: <20595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20595#issuecomment-261907546
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdaiter but it too adds a service module with a default value set to a package. Always use `defaultText` for stuff that shouldn't be evaled during manual build (really, anything but trivial data).
