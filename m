From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Fix 8 python packages in python-unstable
Date: Wed, 17 Jul 2019 13:56:28 +0000
Message-ID: <64952.c512265581@nixpkgs.nixlore.dev>
In-Reply-To: <64952@nixpkgs.nixlore.dev>
References: <64952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64952#issuecomment-512265581
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I feel like the situation with the hashes being base32 probably isn't something to document specifically for python packages, but perhaps in general.

As for about pytest, I'm not sure if we've documented the situation with not mixing versions globally in
`9.14.4.1. Contributing guidelines` but it would be easy to add a note about pytest packages if something like that was there.
