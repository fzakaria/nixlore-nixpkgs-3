From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: use multiple outputs for GNUInstallDirs
Date: Thu, 27 Dec 2018 23:57:08 +0000
Message-ID: <52859.c450256748@nixpkgs.nixlore.dev>
In-Reply-To: <52859@nixpkgs.nixlore.dev>
References: <52859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52859#issuecomment-450256748
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah that makes sense. Perhaps we should make these conditional on ```$outputs != "out"```?
