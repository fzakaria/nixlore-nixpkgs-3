From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.chalice: disable pip version bounds
Date: Sat, 22 Feb 2020 19:19:43 +0000
Message-ID: <80821.c589989433@nixpkgs.nixlore.dev>
In-Reply-To: <80821@nixpkgs.nixlore.dev>
References: <80821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80821#issuecomment-589989433
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this doesn't need to be backported, as release isn't using pip>=20
