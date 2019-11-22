From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beanstalkd: keep jobs in persistent storage
Date: Fri, 22 Nov 2019 09:27:25 +0000
Message-ID: <73884.r321421926@nixpkgs.nixlore.dev>
In-Reply-To: <73884@nixpkgs.nixlore.dev>
References: <73884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73884#pullrequestreview-321421926
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this has some impact on performance but it seems like a good default to have. Let's merge this and make it configurable if users want the option to disable it.

Reviewed-by: zimbatm <zimbatm@users.noreply.github.com>
