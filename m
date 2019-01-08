From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use Software Heritage as a fallback download location
Date: Tue, 08 Jan 2019 15:30:20 +0000
Message-ID: <53653.c452339855@nixpkgs.nixlore.dev>
In-Reply-To: <53653@nixpkgs.nixlore.dev>
References: <53653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53653#issuecomment-452339855
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you can get content from SH using various checksums. There is rate limiting in place though (but for for example Hydra that could possibly be lifted if needed).
