From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: support multiple services
Date: Tue, 12 May 2020 13:56:15 +0000
Message-ID: <86561.c627361921@nixpkgs.nixlore.dev>
In-Reply-To: <86561@nixpkgs.nixlore.dev>
References: <86561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86561#issuecomment-627361921
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah nice! Thanks. One more thing. The name of the runner cannot be overriden currently, right? Could that be configurable, too?

You can use something else instead of `docker-images` for prefix but suffix is needed to check if runner must be re-registered when configuration is changed.
