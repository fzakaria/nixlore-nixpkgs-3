From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a new CPU type specifically for platform-independent Nixpkgs evaluation
Date: Tue, 19 Dec 2017 22:34:16 +0000
Message-ID: <32850.c352907295@nixpkgs.nixlore.dev>
In-Reply-To: <32850@nixpkgs.nixlore.dev>
References: <32850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32850#issuecomment-352907295
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed my mind. I don't think it makes any sense to have build instructions separate from platform, when they can be (and almost always are at least to some extent) platform-specific. I'd rather pursue getting @GrahamcOfBorg only evaluating on platforms listed in `meta.platforms`.
