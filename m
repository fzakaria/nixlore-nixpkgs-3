From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Sat, 05 Oct 2019 21:07:33 +0000
Message-ID: <65041.c538688635@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-538688635
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vladmaraev This might be an issue with your box's cuda configuration and how it interacts with nix. Unfortunately, I am not able to replicate this behavior with your command or with any other versions of cuda (9.0 or 10.0). Oddly enough, I am able to build `pytorchWithCuda` on my laptop which doesn't have an nvidia graphics card (but that shouldn't be relevant here).
