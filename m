From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: change default to `python3`
Date: Fri, 21 Oct 2016 07:20:03 +0000
Message-ID: <19626.c255311876@nixpkgs.nixlore.dev>
In-Reply-To: <19626@nixpkgs.nixlore.dev>
References: <19626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19626#issuecomment-255311876
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin I pushed already a bunch of changes (explicitly passing in `python2`) into staging. In adbaed081596919b085d398c9f46e576e2fbc6a9 and 284f22d19e1dd4d09ee90669565cc89b7e6eaeb0 I pass in `python2` for LLVM 3.7. The other versions of LLVM work fine with Python 3.5.
