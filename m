From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-mfa: init at v0.0.12
Date: Sun, 01 Mar 2020 04:50:29 +0000
Message-ID: <80686.c593053994@nixpkgs.nixlore.dev>
In-Reply-To: <80686@nixpkgs.nixlore.dev>
References: <80686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80686#issuecomment-593053994
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you want to test a build, you shouldn't use `nix-env`, but rahter `nix-build`, and just do `nix-build -A aws-mfa`
