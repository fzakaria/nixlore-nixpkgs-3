From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jack module: init
Date: Sat, 25 May 2019 13:09:44 +0000
Message-ID: <57712.c495917303@nixpkgs.nixlore.dev>
In-Reply-To: <57712@nixpkgs.nixlore.dev>
References: <57712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57712#issuecomment-495917303
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm I just wanted to test this, but I'm not sure it works as intended. I enabled `services.jack.jackd.enable = true;`, but because there's no `wantedBy = [ "multi-user.target" ]` or so for the jackd service, it doesn't even start. Is that right? How do I test this?
