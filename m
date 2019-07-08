From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-buildtools: 0.22.0 -> 0.26.0
Date: Mon, 08 Jul 2019 23:31:10 +0000
Message-ID: <63856.c509429607@nixpkgs.nixlore.dev>
In-Reply-To: <63856@nixpkgs.nixlore.dev>
References: <63856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63856#issuecomment-509429607
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's better not to, even if superficial testing might show it to be working, there might be subtle bugs compared to upstream if we're not using the same versions of dependencies.
