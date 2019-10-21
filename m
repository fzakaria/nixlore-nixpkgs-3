From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrayfire: do not use cudatoolkit at all on darwin
Date: Mon, 21 Oct 2019 11:59:33 +0000
Message-ID: <71454.c544481759@nixpkgs.nixlore.dev>
In-Reply-To: <71454@nixpkgs.nixlore.dev>
References: <71454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71454#issuecomment-544481759
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't you use `opencl-clhpp`, `clblas` from nixpkgs as build inputs ?
And `clfft` too now. :)
