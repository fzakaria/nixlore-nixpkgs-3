From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networking.bonds: add support for arbitrary driverOptions
Date: Sat, 18 Feb 2017 14:47:41 +0000
Message-ID: <22388.c280850078@nixpkgs.nixlore.dev>
In-Reply-To: <22388@nixpkgs.nixlore.dev>
References: <22388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22388#issuecomment-280850078
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't merge stuff like this yourself which can break (and broke) networking and can possibly lock people out of machines that are not on-site. This heavily frustrates people and shipping broken networking code even on unstable is highly unprofessional..
