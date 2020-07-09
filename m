From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Add missing dependency on gnugrep
Date: Thu, 09 Jul 2020 20:53:53 +0000
Message-ID: <86662.c656346129@nixpkgs.nixlore.dev>
In-Reply-To: <86662@nixpkgs.nixlore.dev>
References: <86662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86662#issuecomment-656346129
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@euank yeah, I had sorta assumed that `makeWrapper` did some magic with `buildInputs`, but I suppose that'd be kinda silly - thanks for the specific line suggestion. I've made that change and built + tested it and it works great
