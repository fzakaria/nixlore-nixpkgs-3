From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iodine service: add client mode implimentation
Date: Sat, 26 Mar 2016 17:47:04 +0000
Message-ID: <14222.c201904985@nixpkgs.nixlore.dev>
In-Reply-To: <14222@nixpkgs.nixlore.dev>
References: <14222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14222#issuecomment-201904985
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a mechanism for marking options as deprecated and providing aliases. If that is insufficiently expressive, errors can be thrown instead. Either way, there's no reason to let backwards compatibility cripple improvements more than necessary, IMO. I think this is something users of this module have to discuss, these are just general remarks.
