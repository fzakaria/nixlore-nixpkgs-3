From: "f-f" <f-f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add dhallPackages and add current Prelude
Date: Thu, 25 Oct 2018 22:11:28 +0000
Message-ID: <49116.c433222983@nixpkgs.nixlore.dev>
In-Reply-To: <49116@nixpkgs.nixlore.dev>
References: <49116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49116#issuecomment-433222983
X-GitHub-Login: f-f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch: sorry for the confusion, I'll try to clarify: we just merged the existing Prelude into the `dhall-lang` repo (4 days ago, [here](https://github.com/dhall-lang/dhall-lang/pull/247)), and we didn't declare the `dhall-lang/Prelude` repo as discontinued yet (but it should be, and the authoritative version of the Prelude is now the `dhall-lang` repo)
