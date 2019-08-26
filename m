From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiv2: enabling tests for real
Date: Mon, 26 Aug 2019 13:20:09 +0000
Message-ID: <67489.c524857377@nixpkgs.nixlore.dev>
In-Reply-To: <67489@nixpkgs.nixlore.dev>
References: <67489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67489#issuecomment-524857377
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace now, the tests are failing on darwin instead of aarch64.

```dyld: Library not loaded:   Reason: image not found```
