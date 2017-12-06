From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gcc: Simplify configure flags
Date: Wed, 06 Dec 2017 05:34:20 +0000
Message-ID: <32361.c349539523@nixpkgs.nixlore.dev>
In-Reply-To: <32361@nixpkgs.nixlore.dev>
References: <32361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32361#issuecomment-349539523
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you explain why changing env vars does not rebuild anything? Is it important that your new simple commits are before merge commits (possibly breaking eval or build between the first and the last merge commit, unless you have confirmed that they don't)?
