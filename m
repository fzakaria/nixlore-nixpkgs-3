From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resolve build failed syncserver
Date: Sat, 02 Jun 2018 10:49:06 +0000
Message-ID: <41358.c394077906@nixpkgs.nixlore.dev>
In-Reply-To: <41358@nixpkgs.nixlore.dev>
References: <41358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41358#issuecomment-394077906
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because the mozsvc and server-syncstorage use two incompatibles versions of the same python library, some tests at the installation didn't pass.

But does it work, despite the failing tests?

> So I disabled them meanwhile I try to suggest technical changes in mozsvc application.

I suggest doing this in a single PR with commits for each of the components.
