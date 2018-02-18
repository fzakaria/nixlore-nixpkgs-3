From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: 1.9.0.326 -> 1.9.0.273, refactor, closes #35136
Date: Sun, 18 Feb 2018 21:30:15 +0000
Message-ID: <35140.r97416968@nixpkgs.nixlore.dev>
In-Reply-To: <35140@nixpkgs.nixlore.dev>
References: <35140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35140#pullrequestreview-97416968
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is unfortunate. Let's revert the version, until it's sorted out.
The refactoring of the `wrapProgram` calls looks fine.

Reviewed-by: bendlas <bendlas@users.noreply.github.com>
