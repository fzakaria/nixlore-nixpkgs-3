From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phoronix-test-suite: add tests
Date: Sun, 08 Dec 2019 12:32:13 +0000
Message-ID: <75117.c562943242@nixpkgs.nixlore.dev>
In-Reply-To: <75117@nixpkgs.nixlore.dev>
References: <75117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75117#issuecomment-562943242
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would say that the application builds but does not execute after update is pretty small. 

In general, when packaging, I think «builds and fails to load a library on start» is more typical than «builds and runs but doesn't work even on simplest examples»…
