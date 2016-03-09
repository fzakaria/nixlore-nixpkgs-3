From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cadaver does not read from /etc/ssl on NixOS
Date: Wed, 09 Mar 2016 09:27:23 +0000
Message-ID: <13626.c194203631@nixpkgs.nixlore.dev>
In-Reply-To: <13626@nixpkgs.nixlore.dev>
References: <13626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13626#issuecomment-194203631
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this was fixed via https://github.com/NixOS/nixpkgs/pull/12748. The commit is on current `release-16.03` branch. An update of your channel/repo should do it.
