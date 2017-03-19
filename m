From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: We have a ton of Erlang interpreters and even more top-level attributes for them
Date: Sun, 19 Mar 2017 19:24:08 +0000
Message-ID: <24047.c287640286@nixpkgs.nixlore.dev>
In-Reply-To: <24047@nixpkgs.nixlore.dev>
References: <24047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24047#issuecomment-287640286
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I drafted some cleanup in https://github.com/NixOS/nixpkgs/pull/17240 but never finished it.

As for the versions, I think we should remove all the versions with overrides unless there's a good reason not to. People can use `.override` if they need it. We should probably also use `lowPrio` for the older versions.
