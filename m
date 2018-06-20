From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: pipenv: 10.1.2 -> 11.9.0
Date: Wed, 20 Jun 2018 16:33:53 +0000
Message-ID: <38655.c398814646@nixpkgs.nixlore.dev>
In-Reply-To: <38655@nixpkgs.nixlore.dev>
References: <38655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38655#issuecomment-398814646
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed 7a7463d0a3fe6d39a7fc499a0fd9756a3c671e62 which unbreaks pipenv for me - was previously hitting https://github.com/NixOS/nixpkgs/issues/33713

How can I reproduce the issue with leaking PYTHONPATH?
