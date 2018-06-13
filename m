From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS AMI executes user data on restart
Date: Wed, 13 Jun 2018 06:09:36 +0000
Message-ID: <41826.c396824576@nixpkgs.nixlore.dev>
In-Reply-To: <41826@nixpkgs.nixlore.dev>
References: <41826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41826#issuecomment-396824576
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just use cloud-init, because then this logic doesn't need to be in NixOS anymore. 

On this topic, I think we should also have recommendations as to how to use this feature if at all, because running nixos-rebuild can be a slow operation (not something you would want to do if you have 100s/1000s of machines).
