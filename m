From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: fix build with enableNetworkManager set to true
Date: Tue, 15 Oct 2019 14:55:57 +0000
Message-ID: <71186.r301975814@nixpkgs.nixlore.dev>
In-Reply-To: <71186@nixpkgs.nixlore.dev>
References: <71186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71186#pullrequestreview-301975814
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Right, after 1ff3a0c4986befbda79b108103496fa4f846fd9a nm no longer uses `dbus-glib`, which was propagated.

Reviewed-by: hedning <hedning@users.noreply.github.com>
