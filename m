From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoPackage: disable go module
Date: Thu, 14 Nov 2019 12:42:08 +0000
Message-ID: <73380.c553870951@nixpkgs.nixlore.dev>
In-Reply-To: <73380@nixpkgs.nixlore.dev>
References: <73380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73380#issuecomment-553870951
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It shouldn't, prior to Go 1.13, GO111MODULE=auto does not enable module-mode inside GOPATH https://github.com/golang/go/wiki/Modules#when-do-i-get-old-behavior-vs-new-module-based-behavior
