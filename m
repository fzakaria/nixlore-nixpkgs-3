From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib: add makeOverridableWithName + build*Package overrides
Date: Sat, 09 May 2020 15:14:34 +0000
Message-ID: <87394.c626190768@nixpkgs.nixlore.dev>
In-Reply-To: <87394@nixpkgs.nixlore.dev>
References: <87394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87394#issuecomment-626190768
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good initiative! *But...*. Do we actually *need* another override option? Maybe we should just ensure the custom builders use `.overrideAttrs`?

I still need to extend this, but please have a look at the RFC regarding this topic https://github.com/NixOS/rfcs/pull/67. Please also have a look at the links in the PR which may give more context.
