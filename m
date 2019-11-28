From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/powerdns: Use upstream systemd service file
Date: Thu, 28 Nov 2019 23:04:18 +0000
Message-ID: <74525.c559616411@nixpkgs.nixlore.dev>
In-Reply-To: <74525@nixpkgs.nixlore.dev>
References: <74525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74525#issuecomment-559616411
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't notice the `--config-dir=${configDir}` at the end of the line: It looks like the `ExecStart` still need to be written manually.
