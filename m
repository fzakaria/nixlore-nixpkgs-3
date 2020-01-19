From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] test-driver.py: Share the shared dir between VMs
Date: Sun, 19 Jan 2020 16:45:09 +0000
Message-ID: <77587.c576023127@nixpkgs.nixlore.dev>
In-Reply-To: <77587@nixpkgs.nixlore.dev>
References: <77587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77587#issuecomment-576023127
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, it's the `copy_from_vm` method in `test-driver.py` (which is invoked from that test) that needs to be updated.
