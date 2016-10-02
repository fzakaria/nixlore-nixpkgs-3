From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jre8: minimize minimal build and add more GUI dependencies to the regular one
Date: Sun, 02 Oct 2016 17:50:45 +0000
Message-ID: <19167.c250984537@nixpkgs.nixlore.dev>
In-Reply-To: <19167@nixpkgs.nixlore.dev>
References: <19167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19167#issuecomment-250984537
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With several Java options prefixed applications would use GTK and native font settings (specifically anti-aliasing) by default, so applications would look native and use system DPI. This changes only default style to GTK -- application would still be able to override it if needs to. I'm not sure about font settings however, but I think using system defaults is better anyway.
