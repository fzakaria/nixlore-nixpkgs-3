From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dhparams: Introduce a 'stateful' option
Date: Thu, 26 Apr 2018 06:22:59 +0000
Message-ID: <39526.c384527004@nixpkgs.nixlore.dev>
In-Reply-To: <39526@nixpkgs.nixlore.dev>
References: <39526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39526#issuecomment-384527004
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a side note, I'd also want to add another option to use only a single dhparams file for all services (to reduce generation overhead further - after all the dhparams are public and sent to the user during key exchange), but I think that's something for another pull request.
