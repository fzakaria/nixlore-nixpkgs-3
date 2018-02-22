From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] python: updates and fixes
Date: Thu, 22 Feb 2018 00:50:44 +0000
Message-ID: <35198.c367529849@nixpkgs.nixlore.dev>
In-Reply-To: <35198@nixpkgs.nixlore.dev>
References: <35198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35198#issuecomment-367529849
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas @domenkozar Is it okay that I removed mysql_connector_repackaged? It is currently broken and grepping through Nixpkgs didn't yield any dependents. You can use mysql-connector instead.
