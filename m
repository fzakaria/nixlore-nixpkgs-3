From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] all-packages: Just refer to `self`, not `super`, or `res`
Date: Tue, 05 Feb 2019 06:36:08 +0000
Message-ID: <55097.c460529438@nixpkgs.nixlore.dev>
In-Reply-To: <55097@nixpkgs.nixlore.dev>
References: <55097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55097#issuecomment-460529438
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I think we can add it back if/when that happens. (I perhaps am biased because I think the rigorous separation of build-time and run-time deps from cross + `disallowedRequisites` can be used to achieve the same thing better, making `self` vs `super` distinction just about overriding.)
