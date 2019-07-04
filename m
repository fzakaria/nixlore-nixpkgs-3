From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: deployment.autoLuks deprecation
Date: Thu, 04 Jul 2019 21:24:53 +0000
Message-ID: <62211.c508579008@nixpkgs.nixlore.dev>
In-Reply-To: <62211@nixpkgs.nixlore.dev>
References: <62211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62211#issuecomment-508579008
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `_netdev` to the `autoLuks` devices seems like a good option. We just need to document it together with the `autoLuks` option.

That's what the mount(8) says about it:

>_netdev
> The filesystem resides on a device that requires network access (used to prevent the system from attempting to mount these filesystems until the network has been enabled on the system).
