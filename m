From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AgdaStdlib: v0.12 -> v0.13
Date: Sun, 25 Dec 2016 09:23:57 +0000
Message-ID: <21396.c269115611@nixpkgs.nixlore.dev>
In-Reply-To: <21396@nixpkgs.nixlore.dev>
References: <21396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21396#issuecomment-269115611
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a matter of timing. stdlib v0.13 is supposed to go with Agda 2.5.2, which is not in LTS Haskell (and therefore nixpkgs) yet. I haven't tested stdlib v0.13 with Agda 2.5.1.1, and it doesn't feel right to have them together when each stdlib version is meant for a specific Agda version. stdlib v0.12 is for Agda 2.5.1, and v0.13 is for Agda 2.5.2.
