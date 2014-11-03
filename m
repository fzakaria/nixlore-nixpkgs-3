From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshd does not start when listenAddresses is set to an bridge interface
Date: Mon, 03 Nov 2014 17:44:39 +0000
Message-ID: <4748.c61517041@nixpkgs.nixlore.dev>
In-Reply-To: <4748@nixpkgs.nixlore.dev>
References: <4748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4748#issuecomment-61517041
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens yes maybe it should just be the default, will check what other distros do... and yes the problem might about the fact that it's a target for multiple interfaces, and you may want instead sshd to start only after certian interfaces.
In the case above, the reporter may only want to start after the specific bridge interface.
