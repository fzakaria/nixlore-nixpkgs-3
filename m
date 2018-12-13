From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lz4: Fix pkgsStatic build
Date: Thu, 13 Dec 2018 22:01:56 +0000
Message-ID: <51965.c447136423@nixpkgs.nixlore.dev>
In-Reply-To: <51965@nixpkgs.nixlore.dev>
References: <51965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51965#issuecomment-447136423
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is still a mass-rebuild because `makeFlags` gets extended by your flag. However you can also just address the TODOs and move the commit to staging.
