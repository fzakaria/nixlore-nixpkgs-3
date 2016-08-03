From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab doesn't work on non-NixOS host systems
Date: Wed, 03 Aug 2016 20:31:29 +0000
Message-ID: <11592.c237363274@nixpkgs.nixlore.dev>
In-Reply-To: <11592@nixpkgs.nixlore.dev>
References: <11592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11592#issuecomment-237363274
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think anyone has the time to fix Rails and Gitlab so that it works on every system with a non-writable Rails root directory. Either way some conventions would have to be defined and a lot of code from the NixOS module would somehow have to be converted to a package or environment - I don't think this is worth the hassle. Closing again.
