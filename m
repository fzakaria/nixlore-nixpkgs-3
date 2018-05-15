From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add support for SSL in ocamlPackage.conduit.
Date: Tue, 15 May 2018 14:49:57 +0000
Message-ID: <40552.c389195193@nixpkgs.nixlore.dev>
In-Reply-To: <40552@nixpkgs.nixlore.dev>
References: <40552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40552#issuecomment-389195193
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this change, if you call `cohttp-curl-lwt` on an HTTPS address, it gives an uncaught exception "No SSL support". After this change, it works.
