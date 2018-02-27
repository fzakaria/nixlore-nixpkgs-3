From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diceware: init at 0.9.3
Date: Tue, 27 Feb 2018 13:46:23 +0000
Message-ID: <35569.c368880765@nixpkgs.nixlore.dev>
In-Reply-To: <35569@nixpkgs.nixlore.dev>
References: <35569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35569#issuecomment-368880765
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you need to do this explicitely:
```
doCheck = ''
  py.test -m "not packaging"
'';
```
