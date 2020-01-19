From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] test-driver.py: Share the shared dir between VMs
Date: Sun, 19 Jan 2020 13:39:12 +0000
Message-ID: <77587.c576005559@nixpkgs.nixlore.dev>
In-Reply-To: <77587@nixpkgs.nixlore.dev>
References: <77587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77587#issuecomment-576005559
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@singron confirmed this fixes https://github.com/NixOS/nixpkgs/issues/77378, thanks a lot!

However, `nixosTests.systemd-analyze` now fails. Can you add a fix for it in here, too?
