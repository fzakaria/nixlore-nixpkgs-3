From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: policykit is effectively broken for programs outside the global environment
Date: Mon, 19 Dec 2022 01:42:18 +0000
Message-ID: <29048.c1356964421@nixpkgs.nixlore.dev>
In-Reply-To: <29048@nixpkgs.nixlore.dev>
References: <29048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29048#issuecomment-1356964421
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It isn't really a matter of debugging it - it (polkit) is essentially working as expected, it's just that those expectations are different on NixOS. So what we need to do is to think really hard about the security implications of patching polkit and then subsequently do just that.
