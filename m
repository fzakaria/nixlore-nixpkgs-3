From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_10: remove cache artificates (closure size reduction)
Date: Sat, 14 Jul 2018 01:37:27 +0000
Message-ID: <43504.c404989684@nixpkgs.nixlore.dev>
In-Reply-To: <43504@nixpkgs.nixlore.dev>
References: <43504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43504#issuecomment-404989684
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the iana-etc update, because updating iana-etc will also trigger a go rebuild.
Usually there is only little change in the data so I update iana-etc only infrequently despite the many automatic releases in my repository.
