From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itstool: fix double-shebang issue on macOS
Date: Wed, 04 Dec 2019 07:48:57 +0000
Message-ID: <74942.c561519774@nixpkgs.nixlore.dev>
In-Reply-To: <74942@nixpkgs.nixlore.dev>
References: <74942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74942#issuecomment-561519774
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need a generic solution for this and should not be fixing individual packages. cc @NixOS/darwin-maintainers any ideas? Maybe a darwin-specific hook that patches all shebangs to prefix `usr/bin/env`?
