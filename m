From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Introduce concept of NixOS support states
Date: Sun, 02 Dec 2018 10:12:21 +0000
Message-ID: <23590.c443496091@nixpkgs.nixlore.dev>
In-Reply-To: <23590@nixpkgs.nixlore.dev>
References: <23590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23590#issuecomment-443496091
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Side note: the mechanism used to propagate the “supported” / “not-supported” state requires ability to figure out dynamic information about a `nixpkgs` checkout. As such, I think this mechanism would be interesting also to be able to note “this checkout's version of `apache` is vulnerable to CVE-xxxx-xxxx”, etc.

There is some discussion about this last use case in https://github.com/NixOS/rfcs/pull/34.
