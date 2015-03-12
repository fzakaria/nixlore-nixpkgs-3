From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Do not merge] Rust packaging
Date: Thu, 12 Mar 2015 19:01:19 +0000
Message-ID: <4568.c78571003@nixpkgs.nixlore.dev>
In-Reply-To: <4568@nixpkgs.nixlore.dev>
References: <4568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4568#issuecomment-78571003
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really. I planned to use a dirty hack to force nix to consider the result of `cargo fetch` as deterministic, but I didn't really have time to do anything.

It's pretty low on my todo-list, so if someone wants to give it a go, I'll be able to provide any help I can.
