From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable tests for zope.configuration on Python3.6
Date: Thu, 19 Jan 2017 13:43:03 +0000
Message-ID: <21672.c273779224@nixpkgs.nixlore.dev>
In-Reply-To: <21672@nixpkgs.nixlore.dev>
References: <21672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21672#issuecomment-273779224
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I think I'm having the same issue while trying to package mailman3 with "nested modules" (e.g. `flufl.bounce not found`) at runtime, not only when testing.
