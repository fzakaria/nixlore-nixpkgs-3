From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mopidy-subsonic: init at 1.0.0
Date: Thu, 14 Jan 2016 16:36:32 +0000
Message-ID: <11954.c171693546@nixpkgs.nixlore.dev>
In-Reply-To: <11954@nixpkgs.nixlore.dev>
References: <11954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11954#issuecomment-171693546
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could you add mayflower@52c9a93 that fixes SSL handling in the subsonic library and test it again?

This otherwise breaks with libressl and is future incompatible.
see https://github.com/crustymonkey/py-sonic/pull/13
