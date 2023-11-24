From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitk does not run
Date: Fri, 24 Nov 2023 00:01:13 +0000
Message-ID: <86003.c1825007134@nixpkgs.nixlore.dev>
In-Reply-To: <86003@nixpkgs.nixlore.dev>
References: <86003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86003#issuecomment-1825007134
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately the issue still persists. I'm not personally affected by it. But it does exist.

It surfaces if via X Resources there is a font configured whose name contains a space.

You can reproduce as follows: https://github.com/NixOS/nixpkgs/issues/86003#issuecomment-619420738
