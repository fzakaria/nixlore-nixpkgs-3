From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] php: update build config and php package
Date: Tue, 11 Jun 2019 10:05:35 +0000
Message-ID: <62783.c500776019@nixpkgs.nixlore.dev>
In-Reply-To: <62783@nixpkgs.nixlore.dev>
References: <62783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62783#issuecomment-500776019
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse PHP generates its lexer using re2c from the zend_language_scanner.l definition file - https://phpinternals.net/categories/lexer
