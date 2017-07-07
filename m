From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttf_envy_code_r: init at preview7
Date: Fri, 07 Jul 2017 16:27:46 +0000
Message-ID: <27165.c313729517@nixpkgs.nixlore.dev>
In-Reply-To: <27165@nixpkgs.nixlore.dev>
References: <27165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27165#issuecomment-313729517
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  If we distributed non-distributable packages, that could be quite a legal problem.

That's why I wanted to make sure that this package is only built by the end user. And I realized that NixOS being source-based and only backed by binary caches is ideal for this kind of situation.
