From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc: 0.9.0 -> 0.10.0
Date: Tue, 11 Jun 2019 00:48:51 +0000
Message-ID: <62912.c500644185@nixpkgs.nixlore.dev>
In-Reply-To: <62912@nixpkgs.nixlore.dev>
References: <62912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62912#issuecomment-500644185
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 is breaking here, hence the borg failure -- but x86_64-linux is fine, so I suggest we go ahead and pull this in (from the looks of Hydra, it was already busted on aarch64 anyway)
