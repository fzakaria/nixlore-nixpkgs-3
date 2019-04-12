From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: improve the implementation of the unique function
Date: Fri, 12 Apr 2019 19:40:17 +0000
Message-ID: <59369.c482698357@nixpkgs.nixlore.dev>
In-Reply-To: <59369@nixpkgs.nixlore.dev>
References: <59369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59369#issuecomment-482698357
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The real question about `unique` is: why does it exist at all? The previous incarnation of this function (`uniqueList`) was moved to the lib/deprecated.nix ghetto exactly because we don't want people to use O(n^2) functions in Nixpkgs...
