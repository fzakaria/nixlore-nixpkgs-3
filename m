From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update and add new ZNC modules
Date: Wed, 13 Jan 2016 11:51:11 +0000
Message-ID: <12344.c171264726@nixpkgs.nixlore.dev>
In-Reply-To: <12344@nixpkgs.nixlore.dev>
References: <12344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12344#issuecomment-171264726
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last commit deletes the old ZNC version 1.4.

@lethalman added it cause xchat does not support TLS. I don't know if this still is the case. However if someone really wants to use an insecure protocol it can be turned on in ZNC 1.6. Have a look at `SSLProtocols` over here http://wiki.znc.in/Configuration. It's just disabled in the default configuration.
