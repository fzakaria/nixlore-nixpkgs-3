From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] Staging next
Date: Sat, 20 Jul 2019 07:10:40 +0000
Message-ID: <64982.c513443789@nixpkgs.nixlore.dev>
In-Reply-To: <64982@nixpkgs.nixlore.dev>
References: <64982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64982#issuecomment-513443789
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtk issues hopefully solved with https://github.com/NixOS/nixpkgs/pull/64982/commits/3b24d6e187f6c59cd33003aeeea54cdadc16f180

Open issues:
- darwin bootstrapping fails https://github.com/NixOS/nixpkgs/issues/65136
- docschema5 fails due to unzip cve patch https://github.com/NixOS/nixpkgs/commit/0238946872c1c63709790f6285bf9cc5585a6704
