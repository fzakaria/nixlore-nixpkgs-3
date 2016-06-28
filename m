From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: add findFirstIndex
Date: Tue, 28 Jun 2016 15:26:20 +0000
Message-ID: <16559.c229084712@nixpkgs.nixlore.dev>
In-Reply-To: <16559@nixpkgs.nixlore.dev>
References: <16559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16559#issuecomment-229084712
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My usecase was to separate string `1.2.3-4`, taking `1.2.3` from it. I accomplish it now by finding `-`'s index and taking a substring.

(`getVersion` would return `1.2.3-4` to me)
