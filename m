From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Expose installer ISO's with a newer kernel
Date: Sat, 28 Sep 2019 19:52:38 +0000
Message-ID: <69687.c536220591@nixpkgs.nixlore.dev>
In-Reply-To: <69687@nixpkgs.nixlore.dev>
References: <69687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69687#issuecomment-536220591
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyone know how other distros handle this? I've never heard of newer hardware not booting with certain kernel versions, but I suppose it could happen. My expectation would be that the kernel would boot fine, but not be able to take advantage of all of the newer hardware available. The current kernel should be on 4.19 which is still pretty new! I wonder if there is some kernel config we can set to enable support for this hardware on 4.19.
