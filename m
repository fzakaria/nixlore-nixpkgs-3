From: "rdnetto" <rdnetto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve cross referencing in NixOS Manual
Date: Mon, 16 Apr 2018 23:22:10 +0000
Message-ID: <38831.c381780219@nixpkgs.nixlore.dev>
In-Reply-To: <38831@nixpkgs.nixlore.dev>
References: <38831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38831#issuecomment-381780219
X-GitHub-Login: rdnetto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just one issue: you've modified the indentation in various places, which is mostly fine, except in some cases where the elements actually preserve whitespace, particularly <screen> sections. In these cases it results in worse rendering, since the leading whitespace is preserved. However, I see you've also fixed the same issue in some other places, which is also nice.

I was learning the docbook syntax as I worked through this, so I probably did those sections before I realised that `<screen>` preserved indentation. Should be fixed now, let me know if I've missed any.
