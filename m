From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost 1.53 multithreaded
Date: Sun, 28 Jul 2013 12:06:50 +0000
Message-ID: <784.c21682518@nixpkgs.nixlore.dev>
In-Reply-To: <784@nixpkgs.nixlore.dev>
References: <784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/784#issuecomment-21682518
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we should symlink the appropriately-patterned names? 

The logic that determines these tagged libraries names is really weird. I would not want to re-implement that logic in Nix.
