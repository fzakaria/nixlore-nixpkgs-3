From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do I access SELinux Python bindings?
Date: Sat, 18 Jan 2020 10:22:09 +0000
Message-ID: <70980.c575885818@nixpkgs.nixlore.dev>
In-Reply-To: <70980@nixpkgs.nixlore.dev>
References: <70980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70980#issuecomment-575885818
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue was fixed by https://github.com/NixOS/nixpkgs/pull/71659. You can just use `pythonX.pkgs.libselinux` to get the bindings.

The `nixpart0` failure is unrelated (caused by 56e557257df675bc6b2cbebf3ba5bc6d51b2321c) and I fixed it in 07b8ab4ff79. Thanks for pointing it out.
