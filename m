From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zabbix-server: add extraConfig option
Date: Mon, 03 Nov 2014 13:13:41 +0000
Message-ID: <4801.c61475195@nixpkgs.nixlore.dev>
In-Reply-To: <4801@nixpkgs.nixlore.dev>
References: <4801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4801#issuecomment-61475195
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you set types to configuration options? Just setting `type = types.str;` and similar should do the trick.
