From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.24.0 -> 1.25.0
Date: Mon, 09 Apr 2018 13:33:53 +0000
Message-ID: <38511.c379753416@nixpkgs.nixlore.dev>
In-Reply-To: <38511@nixpkgs.nixlore.dev>
References: <38511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38511#issuecomment-379753416
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

breaks aarch64: https://hydra.nixos.org/build/72562211/nixlog/1
test [debuginfo-gdb] debuginfo/by-value-self-argument-in-trait-impl.rs ... FAILED


I am tempted to just delete this file.
