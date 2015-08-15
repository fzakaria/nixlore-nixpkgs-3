From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-cryptography is failing to build
Date: Sat, 15 Aug 2015 18:50:50 +0000
Message-ID: <9261.c131424917@nixpkgs.nixlore.dev>
In-Reply-To: <9261@nixpkgs.nixlore.dev>
References: <9261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9261#issuecomment-131424917
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl Ah, I see you are likely correct.  It is actually the pytest update that requires an updated version of py.
