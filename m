From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 0.28.2 -> 1.0.1
Date: Wed, 02 Nov 2016 10:53:21 +0000
Message-ID: <19064.c257832359@nixpkgs.nixlore.dev>
In-Reply-To: <19064@nixpkgs.nixlore.dev>
References: <19064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19064#issuecomment-257832359
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I understand the protobuf issue it could affect many more packages and I don't think we can convince all 3rd party developers to move from protobuf to protobuf-lite.

Anyway, I'm for merging Mesos 1.0.1 like it is here and file a new bug for python bindings. It'll be better than broken Mesos like we have it now.
