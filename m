From: "vladmaraev" <vladmaraev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Sat, 05 Oct 2019 22:12:56 +0000
Message-ID: <65041.c538693292@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-538693292
X-GitHub-Login: vladmaraev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stites I will take a look what can be done regarding interaction of nix and cuda. Just as a note, this commit https://github.com/NixOS/nixpkgs/commit/02648a6cc1816b7f0156a5a2b9dcee2c0fbd37cc builds fine and shows `torch.cuda.is_available()` as True, but when I am trying to train my model I get CUDA unknown error.
