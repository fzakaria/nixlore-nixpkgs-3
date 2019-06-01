From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc: 1.19.1 -> 1.21.1
Date: Sat, 01 Jun 2019 20:20:51 +0000
Message-ID: <62428.c497974829@nixpkgs.nixlore.dev>
In-Reply-To: <62428@nixpkgs.nixlore.dev>
References: <62428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62428#issuecomment-497974829
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reviewers, note that `grpcio` and `grpcio-tools` need to be the same versions when this gets bumped.
Currently they're at `1.18.0` so they should be `1.21.1` as well.
