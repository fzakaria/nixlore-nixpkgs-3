From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.38 -> 2.4.39
Date: Thu, 04 Apr 2019 11:19:56 +0000
Message-ID: <58621.c479856836@nixpkgs.nixlore.dev>
In-Reply-To: <58621@nixpkgs.nixlore.dev>
References: <58621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58621#issuecomment-479856836
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Can you please backport this to 18.09? There are at least 2 CVEs which impact the version of apache in 18.09 now, one being quite serious.

https://github.com/NixOS/nixpkgs/issues/58947
https://www-us.apache.org/dist/httpd/CHANGES_2.4
