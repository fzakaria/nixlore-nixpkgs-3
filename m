From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixx: Build with libshout 2.4.1
Date: Sat, 28 Mar 2020 13:30:40 +0000
Message-ID: <82624.r383313333@nixpkgs.nixlore.dev>
In-Reply-To: <82624@nixpkgs.nixlore.dev>
References: <82624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82624#pullrequestreview-383313333
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Wouldn't it be easier and cleaner to include libshout and just make an overrideAttrs to override the specific attrs to build it with an older version rather than duplicating the entire derivation?
