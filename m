From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] particl-core: 0.16.2.0 -> 0.17.0.2
Date: Tue, 23 Oct 2018 10:11:25 +0000
Message-ID: <48836.c432185748@nixpkgs.nixlore.dev>
In-Reply-To: <48836@nixpkgs.nixlore.dev>
References: <48836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48836#issuecomment-432185748
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that running benchmarks during Hydra build doesn't make much sense. But I suggest to keep the tests enabled unless they take so much time that Hydra builds time out. Is that the case here?
