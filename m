From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.35 -> 2.4.37
Date: Sat, 10 Nov 2018 18:19:19 +0000
Message-ID: <50193.c437604955@nixpkgs.nixlore.dev>
In-Reply-To: <50193@nixpkgs.nixlore.dev>
References: <50193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50193#issuecomment-437604955
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let's use this opportunity to replace `nghttp2` with `libnghttp2` (=nghttp2.lib) in the buildInputs
> Objections? (imho httpd has been doing this wrong for a long time, it really just needs the lib for mod_http2)

Would you mind submitting a separate PR for that change?
