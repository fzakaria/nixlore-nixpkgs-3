From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Azure version of NixOS blob
Date: Wed, 13 Feb 2019 20:27:56 +0000
Message-ID: <36262.c463355519@nixpkgs.nixlore.dev>
In-Reply-To: <36262@nixpkgs.nixlore.dev>
References: <36262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36262#issuecomment-463355519
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would there be any possibility of putting something up on Azure Marketplace, e.g., so it would show up with this search? https://azuremarketplace.microsoft.com/en-us/marketplace/apps?search=NixOS&page=1&filters=virtual-machine-images? Even if it is an old image (not actively maintained), it would be super easy for users to just run `nixos-rebuild switch --upgrade` (I guess maybe after updating one's channels, ideally). Or are there security concerns with leaving outdated images up there?
