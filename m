From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyopenssl: 0.15.1 -> 16.0.0
Date: Wed, 10 Aug 2016 18:33:31 +0000
Message-ID: <17641.c238960551@nixpkgs.nixlore.dev>
In-Reply-To: <17641@nixpkgs.nixlore.dev>
References: <17641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17641#issuecomment-238960551
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might fix `tahoelafs`, which is also broken right now. (The root cause, I believe, is a failure to keep PyOpenSSL and Cryptography in sync.)
