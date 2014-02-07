From: "PkmX" <PkmX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Upgrade bumblebee
Date: Fri, 07 Feb 2014 13:26:53 +0000
Message-ID: <1661.c34436067@nixpkgs.nixlore.dev>
In-Reply-To: <1661@nixpkgs.nixlore.dev>
References: <1661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1661#issuecomment-34436067
X-GitHub-Login: PkmX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd service unit provided by [upstream](https://github.com/Bumblebee-Project/Bumblebee/blob/77908f11b4071662ab745d4bb8fd7887d203ce63/scripts/systemd/bumblebeed.service.in) restarts the daemon if it crashes, should we make it the same as well?
