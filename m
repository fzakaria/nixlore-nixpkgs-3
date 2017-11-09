From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Qt 5: revert 5.9.2; remove build temporary directory
Date: Thu, 09 Nov 2017 16:13:27 +0000
Message-ID: <31357.c343205118@nixpkgs.nixlore.dev>
In-Reply-To: <31357@nixpkgs.nixlore.dev>
References: <31357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31357#issuecomment-343205118
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel looks like fe0ab944db2176e6757ae89aeebea16ab8dc69d0 (:+1: for the refactoring cleanup!) is incomplete for 5.6:

* The old directories and files are still present, but at first glance appear unused.
* At least one of the patches for 5.6 didn't make it into the corresponding uber-patch, namely for ICU 59, without which it currently doesn't build (cc #31443).

Thanks for wrangling all this!
