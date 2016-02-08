From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incorrect hostname --fqdn
Date: Mon, 08 Feb 2016 10:28:19 +0000
Message-ID: <10183.c181296467@nixpkgs.nixlore.dev>
In-Reply-To: <10183@nixpkgs.nixlore.dev>
References: <10183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10183#issuecomment-181296467
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a well-known problem caused by the fact that  NixOS won't record the host name as an alias for "127.0.0.1" in `/etc/hosts`.
