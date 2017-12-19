From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Vala cleanup
Date: Tue, 19 Dec 2017 08:04:23 +0000
Message-ID: <32833.c352668409@nixpkgs.nixlore.dev>
In-Reply-To: <32833@nixpkgs.nixlore.dev>
References: <32833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32833#issuecomment-352668409
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, now we have 

* `vala_0_26`:
    * [`finalterm`](https://github.com/p-e-w/finalterm) abandoned
* `vala_0_28`:
    * [`vanubi`](https://github.com/vanubi/vanubi) @lethalman do you still use it?
* `vala_0_34`:
    * [`midori`](http://midori-browser.org/news/)
    * [`synapse`](https://bugs.launchpad.net/synapse-project/) https://bugs.launchpad.net/synapse-project/+bug/1738964

but I am not sure if it is worse to keep them all on the common supported version and drop the rest, or keep each on its own most recent supported version leaving the old valas in the repo.
