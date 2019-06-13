From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask_script: fix hash
Date: Thu, 13 Jun 2019 01:41:51 +0000
Message-ID: <63036.c501515877@nixpkgs.nixlore.dev>
In-Reply-To: <63036@nixpkgs.nixlore.dev>
References: <63036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63036#issuecomment-501515877
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because we're not using a sri hash https://github.com/NixOS/nix/commit/6024dc1d97212130c19d3ff5ce6b1d102837eee6 and current nix prints hashes in that format by default.
