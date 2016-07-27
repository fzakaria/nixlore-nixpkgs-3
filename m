From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Declarative nginx module with ACME support
Date: Wed, 27 Jul 2016 14:09:09 +0000
Message-ID: <15862.c235596465@nixpkgs.nixlore.dev>
In-Reply-To: <15862@nixpkgs.nixlore.dev>
References: <15862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15862#issuecomment-235596465
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this is ready from my side now, everything should be backwards compatible! :tada: 

Recent important change:
The old `httpConfig` is explicitly mutual exclusive to the new structured configuration options. There is a new `appendHttpConfig` for that now.
