From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go packages capture paths under /tmp
Date: Fri, 15 Apr 2016 14:22:59 +0000
Message-ID: <13995.c210481017@nixpkgs.nixlore.dev>
In-Reply-To: <13995@nixpkgs.nixlore.dev>
References: <13995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13995#issuecomment-210481017
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra should we have a check that prevents $out from referring to the build directory?
