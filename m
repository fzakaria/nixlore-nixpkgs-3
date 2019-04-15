From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune: 1.9.0 -> 1.9.1
Date: Mon, 15 Apr 2019 20:09:13 +0000
Message-ID: <59606.c483399508@nixpkgs.nixlore.dev>
In-Reply-To: <59606@nixpkgs.nixlore.dev>
References: <59606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59606#issuecomment-483399508
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failure on darwin is [due to python3 failing to build](https://logs.nix.ci/?attempt_id=25c0163c-841e-47c2-a4bb-bbdfb3875c41&key=nixos%2Fnixpkgs.59606). This should be fixed by https://github.com/NixOS/nixpkgs/commit/fdbcf5ba36709b108302ae27c63e2c7be4e6bf05. Could you rebase on the latest master so that we can check if the build on darwin succeeds?
