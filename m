From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.clean-css: rename to clean-css-cli
Date: Sun, 07 Jun 2020 15:43:54 +0000
Message-ID: <84577.c640237958@nixpkgs.nixlore.dev>
In-Reply-To: <84577@nixpkgs.nixlore.dev>
References: <84577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84577#issuecomment-640237958
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We likely may need to do something with base64 hashes (e.g. apply #89520). Meanwhile, I think, the PR could stick to changing node-packages.json file only.
