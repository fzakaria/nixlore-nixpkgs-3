From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Disable networking.firewall by default
Date: Fri, 19 Feb 2016 05:32:05 +0000
Message-ID: <12957.c186061277@nixpkgs.nixlore.dev>
In-Reply-To: <12957@nixpkgs.nixlore.dev>
References: <12957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12957#issuecomment-186061277
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We just discovered that the firewall blocks avahi as well. `avahi-browse` doesn’t find any services for example, without any notice. That is very bad for the end user.
