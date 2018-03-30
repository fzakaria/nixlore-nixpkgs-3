From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.libais: 0.16 -> 0.17
Date: Fri, 30 Mar 2018 15:56:00 +0000
Message-ID: <37876.r108363941@nixpkgs.nixlore.dev>
In-Reply-To: <37876@nixpkgs.nixlore.dev>
References: <37876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37876#pullrequestreview-108363941
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the expression should be modernized a little more: `buildInputs` needs to be changed to `checkInputs` and checks should best be enabled.
