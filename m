From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] *-wrapper; Switch from `infixSalt` to `suffixSalt`
Date: Sat, 23 May 2020 23:32:57 +0000
Message-ID: <86166.c633153996@nixpkgs.nixlore.dev>
In-Reply-To: <86166@nixpkgs.nixlore.dev>
References: <86166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86166#issuecomment-633153996
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Gaelan Thanks for noticing that! Yes do `BUILD_CC=$CC_FOR_BUILD`, as `BUILD_CC` is a less-/non-standard thing.
