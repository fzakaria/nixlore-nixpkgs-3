From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python urllib3 build cripples metadata
Date: Tue, 11 Dec 2018 14:49:38 +0000
Message-ID: <46318.c446228785@nixpkgs.nixlore.dev>
In-Reply-To: <46318@nixpkgs.nixlore.dev>
References: <46318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46318#issuecomment-446228785
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can try applying https://github.com/urllib3/urllib3/commit/f80ff34bffb2018528ccd2ccf82e533d321f2af8 as a patch if you want.
