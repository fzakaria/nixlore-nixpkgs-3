From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.22.0 doesn't build in Darwin sandbox
Date: Sun, 31 Mar 2019 01:20:01 +0000
Message-ID: <58557.c478303111@nixpkgs.nixlore.dev>
In-Reply-To: <58557@nixpkgs.nixlore.dev>
References: <58557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58557#issuecomment-478303111
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing. This was a misunderstanding. It is known that Ofborg Darwin builds can fail if sandboxing is enabled. Hydra Darwin builds do not enable sandboxing, so Ofborg failures in these scenarios can be ignored if the derivation builds locally and confirmed working on an OSX machine.
