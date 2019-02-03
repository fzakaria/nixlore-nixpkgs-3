From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] all-packages: Just refer to `self`, not `super`, or `res`
Date: Sun, 03 Feb 2019 11:26:36 +0000
Message-ID: <55097.c460043450@nixpkgs.nixlore.dev>
In-Reply-To: <55097@nixpkgs.nixlore.dev>
References: <55097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55097#issuecomment-460043450
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partially reverted in 055ac8e4955294a3ecf6663628d892a486bba06d. Migration message can be removed on master after `release-19.03` is branched out, but no earlier.
