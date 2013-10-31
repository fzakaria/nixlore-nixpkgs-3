From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/logstash: update and simplify to be fully compatible with new version
Date: Thu, 31 Oct 2013 14:48:23 +0000
Message-ID: <1066.c27491823@nixpkgs.nixlore.dev>
In-Reply-To: <1066@nixpkgs.nixlore.dev>
References: <1066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1066#issuecomment-27491823
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay i will do both, but i think if you know logstash it's obvious and much
more understandable and simple as before. I use this in production on two
systems and it works flawlessly(better than previous impementation).

On Thu, Oct 31, 2013 at 3:28 PM, Domen Kožar notifications@github.comwrote:

> Could you add a simple test for logstash? Since this changes the public
> API for logstash configuration, I would say you need to add better
> descriptions for options.
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/1066#issuecomment-27489921
> .
