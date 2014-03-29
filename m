From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Teamspeak 3: Add server package + service module
Date: Sat, 29 Mar 2014 17:03:35 +0000
Message-ID: <2056.c39001684@nixpkgs.nixlore.dev>
In-Reply-To: <2056@nixpkgs.nixlore.dev>
References: <2056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2056#issuecomment-39001684
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shados: You can use `PermissionsStartOnly = true` to make `preStart` run as root.
