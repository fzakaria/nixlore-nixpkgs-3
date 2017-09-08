From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages: undefine LD per default in builder
Date: Fri, 08 Sep 2017 18:03:20 +0000
Message-ID: <29128.r61580060@nixpkgs.nixlore.dev>
In-Reply-To: <29128@nixpkgs.nixlore.dev>
References: <29128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29128#pullrequestreview-61580060
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Putting it in the generic builder is fine, but please continue doing `export LD=$CC`. Alternatively, maybe `MakeMaker` could have a setup hook which does this?
