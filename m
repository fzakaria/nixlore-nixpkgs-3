From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support user-data in minimal ISO image (Was: Add cloud-init service to minimal ISO)
Date: Wed, 18 Apr 2018 09:10:34 +0000
Message-ID: <39076.c382319488@nixpkgs.nixlore.dev>
In-Reply-To: <39076@nixpkgs.nixlore.dev>
References: <39076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39076#issuecomment-382319488
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently using cloud-init to push ssh-keys but I think it would be better to push a `configuration.nix` and rebuild the system.
There is a cloud-init module to write a file and another one to run a command. So, I think via user-data, we could write a `configuration.nix` file a run `nixos-rebuild switch`. But I never tryied.

Do you know the size of the cloud-init closure?
Which cloud provider or IAAS stack are you using?
