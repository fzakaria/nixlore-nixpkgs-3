From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Thu, 16 Apr 2020 15:59:13 +0000
Message-ID: <76653.c614741430@nixpkgs.nixlore.dev>
In-Reply-To: <76653@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#issuecomment-614741430
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could also just pin some arbitrary versions of libraries that we know work with 2.6.1 for the time being

That sounds like a good idea, but isn't that what you're already doing?

In the long run it might be good to have different versions of `Agda` around, so we can downgrade the `Agda` version for those packages which haven't updated.
