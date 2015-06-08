From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] An importable modulesPath, once again
Date: Mon, 08 Jun 2015 09:02:41 +0000
Message-ID: <8204.c109918717@nixpkgs.nixlore.dev>
In-Reply-To: <8204@nixpkgs.nixlore.dev>
References: <8204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8204#issuecomment-109918717
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should change those imports back to `modulesPaths`. Keeping `modulesPath` around for backwards compatibility is one thing, but it shouldn't be used for new deployments.
