From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: add icu support
Date: Sat, 11 Feb 2017 07:56:24 +0000
Message-ID: <22649.c279128571@nixpkgs.nixlore.dev>
In-Reply-To: <22649@nixpkgs.nixlore.dev>
References: <22649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22649#issuecomment-279128571
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to more than double the closure size of both the `bin` and `out` outputs. Maybe it should be build without icu by default?
