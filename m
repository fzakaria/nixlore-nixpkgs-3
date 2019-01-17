From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-watcher: 0.5.0 -> 0.9.0
Date: Thu, 17 Jan 2019 00:41:10 +0000
Message-ID: <51723.c454998495@nixpkgs.nixlore.dev>
In-Reply-To: <51723@nixpkgs.nixlore.dev>
References: <51723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51723#issuecomment-454998495
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done, change it to delete the gazelle binary tools since they can be rebuilt during the build, because it doesn't require accessing the network.
