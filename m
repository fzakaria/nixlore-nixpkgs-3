From: "res0nat0r" <res0nat0r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update from 16.03 to 16.09, problems with /var/setuid-wrappers
Date: Wed, 01 Mar 2017 19:54:09 +0000
Message-ID: <19862.c283450725@nixpkgs.nixlore.dev>
In-Reply-To: <19862@nixpkgs.nixlore.dev>
References: <19862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19862#issuecomment-283450725
X-GitHub-Login: res0nat0r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar Ah, sorry unfortunately then I do not. I was adding some NFS mounts to my `configuration.nix` and restarting the network services killed my ssh session so I don't have the upgrade log anymore.

If I look into booting into single user mode and `chmod u+s` to the sudo binary would that be enough to fix this issue or do you think there are bigger issues still lingering?
