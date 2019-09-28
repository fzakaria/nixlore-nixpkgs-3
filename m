From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.grpcio-tools: fix undefined symbol error on armv6l
Date: Sat, 28 Sep 2019 01:34:01 +0000
Message-ID: <67808.c536140355@nixpkgs.nixlore.dev>
In-Reply-To: <67808@nixpkgs.nixlore.dev>
References: <67808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67808#issuecomment-536140355
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed protobuf on armv6l upstream a while ago (https://github.com/protocolbuffers/protobuf/pull/5227), and I have only seen this issue with `grpcio-tools`. I looked into fixing this upstream, but I think it would be difficult because it is hard to do autotools/CMake style compile tests in Python libraries.
