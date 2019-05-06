From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonic-pi: add midi in/out support
Date: Mon, 06 May 2019 15:40:38 +0000
Message-ID: <60432.c489667583@nixpkgs.nixlore.dev>
In-Reply-To: <60432@nixpkgs.nixlore.dev>
References: <60432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60432#issuecomment-489667583
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be possible to init `osmid` as its own package and perform an explicit version override from `sonic-pi` if really necessary? Otherwise `osmid` exists in nixpkgs as a phantom package, inaccessible outside `sonic-pi` and without important `metadata` like `license`.
