From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagecodecs-lite: init at 2019.4.20
Date: Wed, 04 Sep 2019 20:48:09 +0000
Message-ID: <62754.c528080424@nixpkgs.nixlore.dev>
In-Reply-To: <62754@nixpkgs.nixlore.dev>
References: <62754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62754#issuecomment-528080424
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tbenst sounds like a solid plan.
```
mailman = disabledIf (!isPy3k) (callPackage ../servers/mail/mailman/core.nix { });
```
