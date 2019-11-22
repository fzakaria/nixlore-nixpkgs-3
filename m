From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Add lib.maintainer-groups
Date: Fri, 22 Nov 2019 23:48:46 +0000
Message-ID: <72125.c557735962@nixpkgs.nixlore.dev>
In-Reply-To: <72125@nixpkgs.nixlore.dev>
References: <72125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72125#issuecomment-557735962
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though it is a fundamental thing, should we land more gracefully? It's more difficult to organize changes like this that have many pieces. So if something is committed first it'll be easier down the line.

On the other hand, not having first-class teams at first would mean having to modify every instance of legacy use. And it could possibly hinder adoption because of people waiting for a better implementation.
