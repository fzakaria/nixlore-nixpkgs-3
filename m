From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 76: lua-5.1.5: 1 advisory
Date: Wed, 02 Oct 2019 09:25:11 +0000
Message-ID: <70110.c537412346@nixpkgs.nixlore.dev>
In-Reply-To: <70110@nixpkgs.nixlore.dev>
References: <70110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70110#issuecomment-537412346
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's `pkgs/development/interpreters/lua-5/5.1.0004-Fix-stack-overflow-in-vararg-functions.patch` which needs to be tagged name = "CVE-2014-5461" in the derivation (or simply renamed).
