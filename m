From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] sage: Add darwin support
Date: Thu, 04 Oct 2018 21:59:56 +0000
Message-ID: <45364.c427183642@nixpkgs.nixlore.dev>
In-Reply-To: <45364@nixpkgs.nixlore.dev>
References: <45364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45364#issuecomment-427183642
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the blas thing I would recommend to try if the plain sage package (which currently doesn't run any tests) also fails the fflas_ffpack tests. If not, compare differences in build. If yes, just disable checks on darwin for now (it is reported upstream and nobody has noticed yet so it cannot be too serious).
