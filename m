From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] An importable modulesPath, once again
Date: Tue, 09 Jun 2015 12:49:06 +0000
Message-ID: <8204.c110346812@nixpkgs.nixlore.dev>
In-Reply-To: <8204@nixpkgs.nixlore.dev>
References: <8204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8204#issuecomment-110346812
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand the problem. How is writing `<nixpkgs/...>` jumping through hoops compared to the totally ad hoc `modulesPath`? And how will it do the wrong thing?

Regarding Hydra, it's completely guaranteed what `<nixpkgs>` points to, namely, the `nixpkgs` input of the jobset.
