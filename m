From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skip nonreproducible Util test in paramiko
Date: Tue, 09 Dec 2014 16:35:50 +0000
Message-ID: <5273.c66312167@nixpkgs.nixlore.dev>
In-Reply-To: <5273@nixpkgs.nixlore.dev>
References: <5273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5273#issuecomment-66312167
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future references, the test issues icmp ping on the local machine. If ping are disabled by a firewall the test fails.
