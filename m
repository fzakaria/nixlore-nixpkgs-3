From: "jgertm" <jgertm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixed wrong documentation for Wake-On-LAN feature
Date: Fri, 06 Nov 2015 18:37:43 +0000
Message-ID: <10746.c154496099@nixpkgs.nixlore.dev>
In-Reply-To: <10746@nixpkgs.nixlore.dev>
References: <10746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10746#issuecomment-154496099
X-GitHub-Login: jgertm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's still an issue with WOL though. I think the service needs to run as root but doesn't.
I don't know enough about systemd to fix it though
