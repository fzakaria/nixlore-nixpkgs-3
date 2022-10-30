From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Swapspace: dynamically manage swapspace on NixOS
Date: Sun, 30 Oct 2022 18:43:17 +0000
Message-ID: <88093.c1296324420@nixpkgs.nixlore.dev>
In-Reply-To: <88093@nixpkgs.nixlore.dev>
References: <88093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88093#issuecomment-1296324420
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should reuse the [upstream systemd unit file](https://github.com/Tookmund/Swapspace/blob/master/swapspace.service) by copying it to the package output and then using it in the NixOS module. Let me know if you need help with that. I'll be happy to help you on this.
