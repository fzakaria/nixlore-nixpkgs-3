From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 77: http-client-0.6.4: 1 advisory
Date: Thu, 28 Nov 2019 18:21:01 +0000
Message-ID: <73650.c559578347@nixpkgs.nixlore.dev>
In-Reply-To: <73650@nixpkgs.nixlore.dev>
References: <73650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73650#issuecomment-559578347
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

False positive, the CVE is in the extension (egg) for the CHICKEN Scheme compiler.
The `http-client` we ship is an Haskell package.
