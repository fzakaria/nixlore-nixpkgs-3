From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: use multiple outputs for GNUInstallDirs
Date: Thu, 27 Dec 2018 23:47:45 +0000
Message-ID: <52859.r188195605@nixpkgs.nixlore.dev>
In-Reply-To: <52859@nixpkgs.nixlore.dev>
References: <52859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52859#pullrequestreview-188195605
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me! It looks like CMake is getting quite a lot of flags though. Would it make sense to put these in pkgs/build-support/setup-hooks/multiple-outputs.sh instead? It's a little bit confusing where the right place to include these kinds of things is & okay to leave here for now.

Reviewed-by: matthewbauer <matthewbauer@users.noreply.github.com>
