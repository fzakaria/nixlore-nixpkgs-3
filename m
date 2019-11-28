From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cuda: make cudatoolkit & cudnn packages overrideable
Date: Thu, 28 Nov 2019 15:24:35 +0000
Message-ID: <72826.c559533095@nixpkgs.nixlore.dev>
In-Reply-To: <72826@nixpkgs.nixlore.dev>
References: <72826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72826#issuecomment-559533095
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just saw that also. All the conditionals on the cuda-version were removed from the common.nix file. I'm sorry that I didn't review this PR before.
This should probably be reverted. @andir Could you push a revert and then we'll look into fixing it up again?
