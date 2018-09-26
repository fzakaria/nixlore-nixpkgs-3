From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arpack: 3.5.0 -> 3.6.3
Date: Wed, 26 Sep 2018 08:07:52 +0000
Message-ID: <47325.c424624831@nixpkgs.nixlore.dev>
In-Reply-To: <47325@nixpkgs.nixlore.dev>
References: <47325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47325#issuecomment-424624831
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That version should be good. arpack 3.6.3 resolves a problem that made the tests fail in earlier 3.6.x versions (https://github.com/opencollab/arpack-ng/issues/144).
