From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/deluge: fix directory creation errors
Date: Sun, 01 Sep 2019 15:16:21 +0000
Message-ID: <67888.c526927384@nixpkgs.nixlore.dev>
In-Reply-To: <67888@nixpkgs.nixlore.dev>
References: <67888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67888#issuecomment-526927384
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome! Can we still depend on using `/var/lib/deluge` as a storage for scripts, keys/secrets and other non-Nixified files if it is not created as a home directory?
