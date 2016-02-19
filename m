From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Disable networking.firewall by default
Date: Fri, 19 Feb 2016 01:48:17 +0000
Message-ID: <12957.c186008337@nixpkgs.nixlore.dev>
In-Reply-To: <12957@nixpkgs.nixlore.dev>
References: <12957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12957#issuecomment-186008337
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am in favor of disabling the firewall by default.

Back as a new user I was astounded that my `python -m http.server` &c. were not working. After some search I found out about the firewall, but it induced a considerable amount of stress.
I think the principle of least astonishment should be applied in this case.
