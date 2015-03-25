From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Easy to check to be unquestionably good changes
Date: Wed, 25 Mar 2015 10:17:50 +0000
Message-ID: <6968.c85972359@nixpkgs.nixlore.dev>
In-Reply-To: <6968@nixpkgs.nixlore.dev>
References: <6968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6968#issuecomment-85972359
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman I was under the same impression as @peti, the `config` method is good for global configuration options, but does not allow overriding specific versions of a package so it should be discouraged for general use.
