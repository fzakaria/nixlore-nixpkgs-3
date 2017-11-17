From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing __sincos header on macOS
Date: Fri, 17 Nov 2017 14:36:14 +0000
Message-ID: <31725.c345260205@nixpkgs.nixlore.dev>
In-Reply-To: <31725@nixpkgs.nixlore.dev>
References: <31725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31725#issuecomment-345260205
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`apple_sdk` will almost certainly have it but is unusable in the stdenv unless we want to make the stdenv depend on unfree software, which would mean that Hydra can't build anything for Darwin 😄
