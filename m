From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium won't start under hardened profile
Date: Sun, 11 Jun 2017 06:24:40 +0000
Message-ID: <26511.c307609626@nixpkgs.nixlore.dev>
In-Reply-To: <26511@nixpkgs.nixlore.dev>
References: <26511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26511#issuecomment-307609626
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that I can either enable user namespaces and their
accompanying vulnerabilities, and use Chromium's user namespace
sandbox, or enable setuid bits and their accompanying vulnerabilities,
and use Chromium's setuid sandbox.

Perhaps a silver bullet for permitting the use of these features by
Chromium only might be found in SELinux, though last I heard there's
no support for SELinux in NixOS.
