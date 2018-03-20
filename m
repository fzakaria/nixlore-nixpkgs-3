From: "djahandarie" <djahandarie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Network interface no longer configured by DHCP (17.09)
Date: Tue, 20 Mar 2018 17:53:28 +0000
Message-ID: <30405.c374695207@nixpkgs.nixlore.dev>
In-Reply-To: <30405@nixpkgs.nixlore.dev>
References: <30405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30405#issuecomment-374695207
X-GitHub-Login: djahandarie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also encountered the same issue (finally restarted today after upgrading to 17.09 months ago). Manually starting dhcpcd.service after boot works fine, it just doesn't start automatically. Did you end up making any progress into understanding why?
