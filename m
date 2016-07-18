From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix Spidermonkey builds (on ARM)
Date: Mon, 18 Jul 2016 04:46:52 +0000
Message-ID: <16850.c233228062@nixpkgs.nixlore.dev>
In-Reply-To: <16850@nixpkgs.nixlore.dev>
References: <16850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16850#issuecomment-233228062
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing the FPU flags made the tests work with GCC 5 again. So once I rebuild other parts of my system to check for any breakage, I will pick up the `185` and `31` fixes to go with that.
