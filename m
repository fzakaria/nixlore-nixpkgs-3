From: "vanzef" <vanzef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [18.09] X-Server fails to start since latest update
Date: Thu, 07 Mar 2019 18:51:43 +0000
Message-ID: <56904.c470648470@nixpkgs.nixlore.dev>
In-Reply-To: <56904@nixpkgs.nixlore.dev>
References: <56904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56904#issuecomment-470648470
X-GitHub-Login: vanzef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know ... I guess journalctl does not give me the nixos-rebuild logs, right?

I'm not sure, but you can try copying `xorg.conf` from the working generation (or rebuild generation) to verify if it is the problem.
