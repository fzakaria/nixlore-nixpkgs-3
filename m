From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sequoia fails at checkPhase
Date: Tue, 08 Oct 2019 06:32:27 +0000
Message-ID: <70646.c539361482@nixpkgs.nixlore.dev>
In-Reply-To: <70646@nixpkgs.nixlore.dev>
References: <70646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70646#issuecomment-539361482
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can try this `ulimit` indeed. The question is, what are the default limits of a build user on hydra? Are we sure this might make a difference?
