From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Apache Guacamole
Date: Wed, 09 Aug 2023 08:41:07 +0000
Message-ID: <17879.c1670913253@nixpkgs.nixlore.dev>
In-Reply-To: <17879@nixpkgs.nixlore.dev>
References: <17879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17879#issuecomment-1670913253
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to me that the discussion is shifting more towards the configuration of the proxy rather than focusing on Guacamole itself.

I must confess, I'm unfamiliar with nginx, as my experience is primarily with [Caddy](https://caddyserver.com/) — which I highly recommend you give a try, by the way! 😉

To approach this issue more systematically, I suggest first setting up Guacamole without the proxy. This should be a fairly straightforward process. Once you've successfully configured Guacamole, you can then layer the proxy on top. Breaking it down into these two separate steps may simplify the process and help identify any underlying issues more clearly.
