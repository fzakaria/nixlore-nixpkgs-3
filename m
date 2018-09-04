From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Tue, 04 Sep 2018 10:02:50 +0000
Message-ID: <45717.c418311674@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#issuecomment-418311674
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, if there is a warning which I cannot disable, it might just as well have been an fatal error. Otherwise it just drowns out the real errors/warnings in the noise.

If we fix all uses in nixpkgs it would not be noise. It would alert out of tree users to the change without breaking their workflow immediately. I think that is the exact right use of a warning.
