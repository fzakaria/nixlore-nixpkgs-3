From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nixos] Login prompt appears over the status text while loading
Date: Mon, 14 Oct 2013 10:04:45 +0000
Message-ID: <1074.c26246350@nixpkgs.nixlore.dev>
In-Reply-To: <1074@nixpkgs.nixlore.dev>
References: <1074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1074#issuecomment-26246350
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It happens due to the fact systemd is async. Could still be improved though :)
