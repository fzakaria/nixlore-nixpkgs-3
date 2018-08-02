From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix androidndk "ensure unaffected test"
Date: Thu, 02 Aug 2018 20:17:33 +0000
Message-ID: <44308.r142958699@nixpkgs.nixlore.dev>
In-Reply-To: <44308@nixpkgs.nixlore.dev>
References: <44308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44308#pullrequestreview-142958699
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good! Note I think enough of this to get the tests passing can go direct to master. (If `TARGET_TRIPLE` really is not a thing, then it shouldn't hurt to temporarily keep it defined as `hostPlatform.config`.)

Reviewed-by: Ericson2314 <Ericson2314@users.noreply.github.com>
