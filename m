From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Find a better pattern for using Nixpkgs config
Date: Wed, 22 Apr 2015 13:16:37 +0000
Message-ID: <7446.c95174081@nixpkgs.nixlore.dev>
In-Reply-To: <7446@nixpkgs.nixlore.dev>
References: <7446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7446#issuecomment-95174081
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wednesday, April 22, 2015 01:26:23 lethalman wrote:

> About fixing the naming ecc., that's the last problem, really. It will be
> done, step by step, as packages break, ecc.. I don't even think about it.

Packages won't break, they simply won't use the global flag values unless you 
unify the flag names. And local flags already work just fine.
