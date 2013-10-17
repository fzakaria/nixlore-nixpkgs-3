From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] munin: refactor package and add nixos service
Date: Thu, 17 Oct 2013 21:01:38 +0000
Message-ID: <1090.c26552604@nixpkgs.nixlore.dev>
In-Reply-To: <1090@nixpkgs.nixlore.dev>
References: <1090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1090#issuecomment-26552604
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor done. I think PATH wrapper is kind-of appropriate since it will detect all the things you have installed. The only issue is if you install something after plugins were configured, we would need to generate plugins maybe for each nixos-rebuild. Don't know any alternatives besides manually passing all supported bins one by one, which would be quite a lot of work to have it up to date always.
