From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.muffin: init at 4.4.2
Date: Wed, 18 Mar 2020 03:08:45 +0000
Message-ID: <78117.c600401794@nixpkgs.nixlore.dev>
In-Reply-To: <78117@nixpkgs.nixlore.dev>
References: <78117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78117#issuecomment-600401794
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

have to re-add autoreconf hook since it breaks the build: https://logs.nix.ci/?key=nixos/nixpkgs.78117&attempt_id=c676be4a-2afd-4b9d-8e00-b68645c54342
