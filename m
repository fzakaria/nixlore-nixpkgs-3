From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR21: 21.1.2 -> 21.1.3
Date: Fri, 30 Nov 2018 10:41:21 +0000
Message-ID: <50981.c443163962@nixpkgs.nixlore.dev>
In-Reply-To: <50981@nixpkgs.nixlore.dev>
References: <50981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50981#issuecomment-443163962
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50981&attempt_id=359442ed-6b64-43a2-ac19-7a1e515d8d83)

Attempted: erlangR21

Partial log (click to expand)
```
/nix/store/kkaqigkq49xp4sgn3cd6gqj60z86h0v0-erlang-21.1.3/lib/erlang/erts-10.1.3/bin/start.src: interpreter directive changed from "/bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
/nix/store/kkaqigkq49xp4sgn3cd6gqj60z86h0v0-erlang-21.1.3/lib/erlang/erts-10.1.3/bin/start_erl.src: interpreter directive changed from "/bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
/nix/store/kkaqigkq49xp4sgn3cd6gqj60z86h0v0-erlang-21.1.3/lib/erlang/erts-10.1.3/bin/erl.src: interpreter directive changed from "/bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
/nix/store/kkaqigkq49xp4sgn3cd6gqj60z86h0v0-erlang-21.1.3/lib/erlang/erts-10.1.3/bin/erl: interpreter directive changed from "/bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
/nix/store/kkaqigkq49xp4sgn3cd6gqj60z86h0v0-erlang-21.1.3/lib/erlang/erts-10.1.3/bin/start: interpreter directive changed from "/bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/kkaqigkq49xp4sgn3cd6gqj60z86h0v0-erlang-21.1.3...
wrong ELF type
wrong ELF type
wrong ELF type
/nix/store/kkaqigkq49xp4sgn3cd6gqj60z86h0v0-erlang-21.1.3
```
