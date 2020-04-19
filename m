From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs: providing ImageMagick support
Date: Sun, 19 Apr 2020 09:36:30 +0000
Message-ID: <70631.c616087195@nixpkgs.nixlore.dev>
In-Reply-To: <70631@nixpkgs.nixlore.dev>
References: <70631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70631#issuecomment-616087195
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cab404

You mentioned, "at least it works for telega".

'cuz I tried some time ago, `telega` server failed to build on NixOS. As an example, `telega` upstream doc mentions:

> It will install headers to /usr/local/include and library itself into /usr/local/lib. These paths are hardcoded in telega.el.

AFAIR that is not the only hardcode place.

Upstream things are so upstream.

Is it working for you on NixOS and how you achieved it?
