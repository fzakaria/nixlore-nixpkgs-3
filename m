From: "winterdeaf" <winterdeaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.03] virtualbox: 6.0.14 -> 6.1.4
Date: Wed, 18 Mar 2020 00:02:41 +0000
Message-ID: <82693.c600358042@nixpkgs.nixlore.dev>
In-Reply-To: <82693@nixpkgs.nixlore.dev>
References: <82693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82693#issuecomment-600358042
X-GitHub-Login: winterdeaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `virtualboxExtpack` version is out of sync with `virtualbox` and therefore not loadable.
> 
> #82774 fixes this on master and should probably be included in the backport.

Thank you for catching that! I will cherry-pick it as soon as #82774 gets merged.
