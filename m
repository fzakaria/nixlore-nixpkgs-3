From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: add icu support
Date: Sat, 11 Feb 2017 08:15:38 +0000
Message-ID: <22649.c279129283@nixpkgs.nixlore.dev>
In-Reply-To: <22649@nixpkgs.nixlore.dev>
References: <22649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22649#issuecomment-279129283
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the Nixpkgs manual only mentions multiple outputs, but that won't help us here.
I think the best practice is here, `put in only what you need, and everything else is optional`.

If someone needs `xmllint` with ICU support they can build a version of `libxml2` that has it. Therefore I suggest you make it an optional feature.

Please rebase your work to staging.
