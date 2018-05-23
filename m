From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: add darwin support
Date: Wed, 23 May 2018 13:49:56 +0000
Message-ID: <40990.c391353779@nixpkgs.nixlore.dev>
In-Reply-To: <40990@nixpkgs.nixlore.dev>
References: <40990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40990#issuecomment-391353779
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested by building Bazel on macOS 10.13, Ubuntu 18 and NixOS 18.

Also built a java codebase with it on macOS.

Couldn't test with `nox-review` as it wasn't working well inside the vagrant box.
