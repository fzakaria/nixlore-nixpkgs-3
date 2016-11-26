From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to override a package for all of nixpkgs *except for* a small number of packages?
Date: Sat, 26 Nov 2016 09:17:13 +0000
Message-ID: <20543.c263053147@nixpkgs.nixlore.dev>
In-Reply-To: <20543@nixpkgs.nixlore.dev>
References: <20543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20543#issuecomment-263053147
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I had in the OP worked. The problem is, nodejs/cyrus_sasl weren't compatible with the version of OpenSSL I was passing, and I missed it in the error logs.
