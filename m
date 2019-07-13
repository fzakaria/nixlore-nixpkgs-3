From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-web: fallback to example config
Date: Sat, 13 Jul 2019 15:13:12 +0000
Message-ID: <64687.r261545121@nixpkgs.nixlore.dev>
In-Reply-To: <64687@nixpkgs.nixlore.dev>
References: <64687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64687#pullrequestreview-261545121
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Things I've done to test

* launched `riot-desktop` (already logged in) :heavy_check_mark: 
* don't see https://github.com/NixOS/nixpkgs/issues/64543 :heavy_check_mark:

---

* launched `riot-desktop` (not logged in) :heavy_check_mark: 
* don't see https://github.com/NixOS/nixpkgs/issues/64543 :heavy_check_mark: 
* can login :heavy_check_mark:

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
