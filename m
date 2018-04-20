From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: async_generator is missing from our version of aiohttp
Date: Fri, 20 Apr 2018 09:28:48 +0000
Message-ID: <39185.c383040705@nixpkgs.nixlore.dev>
In-Reply-To: <39185@nixpkgs.nixlore.dev>
References: <39185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39185#issuecomment-383040705
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out I already added it to `checkInputs`, you'll just have to wait until https://github.com/NixOS/nixpkgs/commit/861283c3b34569f329a808b1a18d513fcdcfac9e lands in master or cherry-pick that commit.
