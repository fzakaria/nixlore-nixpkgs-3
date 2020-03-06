From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: Revive the haproxy user and group
Date: Fri, 06 Mar 2020 18:17:20 +0000
Message-ID: <80904.c595894957@nixpkgs.nixlore.dev>
In-Reply-To: <80904@nixpkgs.nixlore.dev>
References: <80904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80904#issuecomment-595894957
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Sorry, I haven't had the time to investigate this further yet, but reading up on the `StateDirectory`, per your suggestion, it seems file ownership will be automatically adjusted, so that should work for me. I'll have to try it and report back. If it works, the solution would be to specify a `StateDirectory = "haproxy"` in the service config and document how to feed haproxy a TLS certificate bundle, since it's not obvious and a common use case for haproxy is TLS termination.

Don't worry, it's not an issue for me yet, since I'm running stable in production. :) Glad to hear you liked the talk, btw. :)
