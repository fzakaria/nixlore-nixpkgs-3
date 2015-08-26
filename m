From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softether: support SoftEther VPN 4.18
Date: Wed, 26 Aug 2015 08:46:01 +0000
Message-ID: <9376.c134900533@nixpkgs.nixlore.dev>
In-Reply-To: <9376@nixpkgs.nixlore.dev>
References: <9376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9376#issuecomment-134900533
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't tested the nixos module but looks fine. Would be better to directly define the systemd service rather than jobs, though.
