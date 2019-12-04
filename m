From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: fix strict action env
Date: Wed, 04 Dec 2019 13:54:41 +0000
Message-ID: <73309.c561655530@nixpkgs.nixlore.dev>
In-Reply-To: <73309@nixpkgs.nixlore.dev>
References: <73309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73309#issuecomment-561655530
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, definitely seen it before, I'm pretty sure it's already broken on master, note it's in `bazel.tests`, not in `bazel`, so it doesn't prevent the nix binary cache from having a darwin bazel build, that's why we haven't focused on figuring that out.
