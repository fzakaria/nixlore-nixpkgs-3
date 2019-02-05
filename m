From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] all-packages: Just refer to `self`, not `super`, or `res`
Date: Tue, 05 Feb 2019 03:29:16 +0000
Message-ID: <55097.c460500633@nixpkgs.nixlore.dev>
In-Reply-To: <55097@nixpkgs.nixlore.dev>
References: <55097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55097#issuecomment-460500633
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `res` should go. `super` was already there but had a different name. Aren't we supposed to keep `super` around for the @nbp vulnerability patching proposal?
