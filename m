From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl should try a different mirror if the original returned unexpected contents
Date: Sun, 27 Apr 2014 18:49:15 +0000
Message-ID: <2284.c41505182@nixpkgs.nixlore.dev>
In-Reply-To: <2284@nixpkgs.nixlore.dev>
References: <2284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2284#issuecomment-41505182
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

why? curl is more than capable of its task. Wget wouldn't add anything, apart from precious disk space on the installer cd.

I don't think providing workarounds for technically misconfigured sytems/networks (as mentioned in that email thread) does any good. What if I have my DNS server misconfigured? Should we have a fallback to public DNS servers (like 8.8.8.8) too in case a lookup fails?

I do like the original proposal (multiple urls, fallback) because it often happens that servers are (temporarily) down. But those are clearly upstream problems, which a user cannot control.
