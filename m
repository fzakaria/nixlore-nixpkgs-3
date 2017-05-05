From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nox: fix darwin build
Date: Fri, 05 May 2017 07:33:15 +0000
Message-ID: <25414.c299400901@nixpkgs.nixlore.dev>
In-Reply-To: <25414@nixpkgs.nixlore.dev>
References: <25414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25414#issuecomment-299400901
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering its a plugin to `pytest` its a bit weird to declare `pytest` as a dependency I think. Instead, it might make more sense to have something like `pytest.withPlugins`. But I think its clear that that is just creating work without really solving any issue.
