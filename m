From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pre-generate fontconfig caches
Date: Fri, 29 Jan 2016 13:23:43 +0000
Message-ID: <12668.c176751985@nixpkgs.nixlore.dev>
In-Reply-To: <12668@nixpkgs.nixlore.dev>
References: <12668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12668#issuecomment-176751985
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more thing to notice: I haven't bothered to add the cache to fontconfig 2.10. In fact, why do we still have it there? 2.11 is more than 2 years old and nothing references `fontconfig_210` in nixpkgs.
