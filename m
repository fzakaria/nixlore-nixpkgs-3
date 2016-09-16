From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel-common: Add ZBUD
Date: Fri, 16 Sep 2016 13:18:52 +0000
Message-ID: <18661.c247598241@nixpkgs.nixlore.dev>
In-Reply-To: <18661@nixpkgs.nixlore.dev>
References: <18661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18661#issuecomment-247598241
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds a bit like it's working around an upstream problem, either the kconfig dependencies should prevent an invalid configuration from being selected, or the code should cope with the default being a module.
