From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorflow build fails on master
Date: Tue, 27 Feb 2018 00:37:37 +0000
Message-ID: <31492.c368703421@nixpkgs.nixlore.dev>
In-Reply-To: <31492@nixpkgs.nixlore.dev>
References: <31492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31492#issuecomment-368703421
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in https://github.com/NixOS/nixpkgs/commit/94ebc13a6ac5c6448a932ca48ae9e2bd9ce755ea -- the core issue was tensorfow after all, because I tested exclusively CUDA builds this has been left unnoticed. Let's leave this open until Hydra builds the package.
