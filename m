From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 20190521 -> 20191018
Date: Sun, 20 Oct 2019 17:28:46 +0000
Message-ID: <71316.c544273135@nixpkgs.nixlore.dev>
In-Reply-To: <71316@nixpkgs.nixlore.dev>
References: <71316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71316#issuecomment-544273135
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Hydra it has been failing to build on aarch64 and darwin forever.
It should be restricted to x86 linux platforms.
