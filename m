From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcef: init at 51.0.2704.47-1414
Date: Sat, 28 May 2016 20:38:56 +0000
Message-ID: <15648.c222328657@nixpkgs.nixlore.dev>
In-Reply-To: <15648@nixpkgs.nixlore.dev>
References: <15648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15648#issuecomment-222328657
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! So, the only problem is "how to find out version which Unity actually uses"... or rather "how to find out version which _we_ built", because those `git rev-list --count` numbers are way smaller than those from Unity or in libcef documentation.
