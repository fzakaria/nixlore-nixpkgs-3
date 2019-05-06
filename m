From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf4: fix tests on some machines
Date: Mon, 06 May 2019 21:24:09 +0000
Message-ID: <61059.c489784530@nixpkgs.nixlore.dev>
In-Reply-To: <61059@nixpkgs.nixlore.dev>
References: <61059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61059#issuecomment-489784530
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might want to try what effect disabling parallel building using `enableParallelBuilding = false;` has.
