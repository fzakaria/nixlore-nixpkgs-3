From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [RDY] pythonPackages.cmd2: 0.7.7 -> 0.8.0
Date: Mon, 19 Feb 2018 15:34:25 +0000
Message-ID: <35162.c366727634@nixpkgs.nixlore.dev>
In-Reply-To: <35162@nixpkgs.nixlore.dev>
References: <35162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35162#issuecomment-366727634
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe, you have luck running the tests with
```
checkPhase = ''
  py.test
'';
```
