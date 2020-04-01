From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.wolframclient: init at 1.1.2
Date: Wed, 01 Apr 2020 17:59:01 +0000
Message-ID: <83892.c607402503@nixpkgs.nixlore.dev>
In-Reply-To: <83892@nixpkgs.nixlore.dev>
References: <83892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83892#issuecomment-607402503
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sure, but for pure python packages, it's very easy to just do `nix-shell -p python3; python -m venv venv; ./venv/bin/activate ; pip install wolframclient`
