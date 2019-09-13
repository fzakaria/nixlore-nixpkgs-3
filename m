From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures: 19.09 edition
Date: Fri, 13 Sep 2019 18:43:58 +0000
Message-ID: <68361.c531348673@nixpkgs.nixlore.dev>
In-Reply-To: <68361@nixpkgs.nixlore.dev>
References: <68361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68361#issuecomment-531348673
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the broken NixOS tests for the Hydra module: I can reproduce the timeout locally, so this appears to be an actual issue. Currently investigating why.
