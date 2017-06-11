From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: Add optional LDAP support, allow changing package in service
Date: Sun, 11 Jun 2017 18:30:08 +0000
Message-ID: <26420.r43325998@nixpkgs.nixlore.dev>
In-Reply-To: <26420@nixpkgs.nixlore.dev>
References: <26420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26420#pullrequestreview-43325998
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

IMHO, the package attribute is redundant and doesn't add any functionality that cannot be achieved without it. Defining a `package` makes sense for some packages who have many (potentially incompatible) versions in Nixpkgs, like PostgreSQL, but Postfix doesn't strike me as a tool that falls into this category.
