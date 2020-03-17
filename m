From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd: apply .link even when networkd is disabled
Date: Tue, 17 Mar 2020 10:14:04 +0000
Message-ID: <82310.c599987991@nixpkgs.nixlore.dev>
In-Reply-To: <82310@nixpkgs.nixlore.dev>
References: <82310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82310#issuecomment-599987991
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat it might have something to do with the recent measures to not evaluate everything at once.

Can you cherry-pick the other two commits to master? (Maybe we need to change 36ef112a477034fc6d1d9170bf1bcda0140a8d1d slightly due to the revert of 1115959a8d4d73ad73341563dc8bbf52230a281e).
