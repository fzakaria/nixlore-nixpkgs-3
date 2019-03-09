From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyext: 0.6 -> 0.8
Date: Sat, 09 Mar 2019 19:37:16 +0000
Message-ID: <57128.c471214998@nixpkgs.nixlore.dev>
In-Reply-To: <57128@nixpkgs.nixlore.dev>
References: <57128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57128#issuecomment-471214998
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace Thank you for your feedback, just uploaded all the proposed changes and change the target branch to `staging-next`, because of the large number of rebuilds.

And thank you for responding well.

However, we don't usually merge a change into staging-next unless it explicitly stabilizes it so it can be promoted to master.
Also think the rebuilds are just from `pythonPackages.protobuf` and python packages build quick, so this can go to `master`.
