From: "singron" <singron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] test-driver.py: Share the shared dir between VMs
Date: Sun, 19 Jan 2020 18:46:22 +0000
Message-ID: <77587.c576034003@nixpkgs.nixlore.dev>
In-Reply-To: <77587@nixpkgs.nixlore.dev>
References: <77587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77587#issuecomment-576034003
X-GitHub-Login: singron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated `copy_from_vm`. I think that's the only other method that needs to be updated because it uses `self.shared_dir`.
