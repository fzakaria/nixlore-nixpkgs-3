From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking-interfaces: change preferTempAddress to allow disabling temp addresses
Date: Sat, 01 Feb 2020 10:48:46 +0000
Message-ID: <78843.c581017706@nixpkgs.nixlore.dev>
In-Reply-To: <78843@nixpkgs.nixlore.dev>
References: <78843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78843#issuecomment-581017706
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I applied your suggestion. The tests passes on my end. Let's test again with:

@GrahamcOfBorg test networking.scripted.privacy networking.networkd.privacy
