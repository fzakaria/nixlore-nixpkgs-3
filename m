From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Thu, 06 Dec 2018 19:35:06 +0000
Message-ID: <51551.c445001304@nixpkgs.nixlore.dev>
In-Reply-To: <51551@nixpkgs.nixlore.dev>
References: <51551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51551#issuecomment-445001304
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. Then can you rename the setcap wrapper to something else but `nginx`? It would be only usable to the nginx user anyway.
