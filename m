From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firewall service fails to start
Date: Wed, 30 Apr 2014 14:02:30 +0000
Message-ID: <2435.c41799630@nixpkgs.nixlore.dev>
In-Reply-To: <2435@nixpkgs.nixlore.dev>
References: <2435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2435#issuecomment-41799630
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turned out to be an incomplete kernel config, enabling all of the netfilter settings fixed this.
