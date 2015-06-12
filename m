From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] gmp6: Fix build on ARM
Date: Fri, 12 Jun 2015 14:50:59 +0000
Message-ID: <8307.c111517170@nixpkgs.nixlore.dev>
In-Reply-To: <8307@nixpkgs.nixlore.dev>
References: <8307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8307#issuecomment-111517170
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. It just reminded me that (IIRC) the Buildroot project had issues with config.guess scripts and ended up distributing their own (copy of newest upstream), injecting it into packages that had old/broken config.guess scripts.
