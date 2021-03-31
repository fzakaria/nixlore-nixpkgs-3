From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bundle an expression that produces the smallest viable NixOS image
Date: Wed, 31 Mar 2021 07:29:08 +0000
Message-ID: <21315.c810842776@nixpkgs.nixlore.dev>
In-Reply-To: <21315@nixpkgs.nixlore.dev>
References: <21315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21315#issuecomment-810842776
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>`bcache-tools` seems to be included even when `bcachefs` is not present

@kisik21 `bcache` and `bcachefs` are different things. `bcachefs-tools` is not included by default

i support the initial idea of this issue. that's why i introduced `defaultPackages`
