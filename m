From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Postgresql: multiple instances, OpenSSL, flexible configuration
Date: Tue, 09 Dec 2014 15:10:02 +0000
Message-ID: <5271.c66296659@nixpkgs.nixlore.dev>
In-Reply-To: <5271@nixpkgs.nixlore.dev>
References: <5271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5271#issuecomment-66296659
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @edolstra I'm talking about completely replacing the current module with `services.postgresql.<instance>`. Wrong, nothing. But I'd prefer if all the services would have this format.

This would need some convention for inter-service dependency, though.
