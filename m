From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cxxtools: init at 2.2.1
Date: Tue, 16 Aug 2016 12:58:42 +0000
Message-ID: <17777.c240093599@nixpkgs.nixlore.dev>
In-Reply-To: <17777@nixpkgs.nixlore.dev>
References: <17777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17777#issuecomment-240093599
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on darwin/clang, see the travis log. Either fix the bug or remove darwin from `meta.platforms`.
