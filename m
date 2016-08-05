From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium won't start under a grsecurity kernel
Date: Fri, 05 Aug 2016 22:25:45 +0000
Message-ID: <17460.c237980380@nixpkgs.nixlore.dev>
In-Reply-To: <17460@nixpkgs.nixlore.dev>
References: <17460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17460#issuecomment-237980380
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz also, just to be sure we're on the same page (reading over the chromium commit message makes me suspect we might not be): my understanding is that the SUID sandbox only enhances security inasmuch as it enables the use of namespaces on systems where unprivileged namespaces are unavailable. The chromium sandbox comprises namespaces + seccomp filtering.
