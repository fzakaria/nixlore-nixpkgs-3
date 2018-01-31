From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manual/options-to-docbook: remove string escaping
Date: Wed, 31 Jan 2018 23:29:27 +0000
Message-ID: <34469.c362106221@nixpkgs.nixlore.dev>
In-Reply-To: <34469@nixpkgs.nixlore.dev>
References: <34469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34469#issuecomment-362106221
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized that the backslash in `"\${someExpression}"` has to be escaped on github, when backticks are not used, in case someone was wondering about the initial comment before :)
