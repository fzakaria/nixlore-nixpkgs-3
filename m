From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Meta refactor
Date: Mon, 30 Jan 2017 09:57:39 +0000
Message-ID: <22277.c276021169@nixpkgs.nixlore.dev>
In-Reply-To: <22277@nixpkgs.nixlore.dev>
References: <22277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22277#issuecomment-276021169
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this mean that `nix-env -qa` will now show disallowed/broken packages? The intent was that they *don't* show up.

Moving meta checking into a separate file is a good idea, though I'm not sure if it should be added to `lib` (since `lib` is more for generic functions rather than specific functions used in only one place).
