From: "hpfr" <hpfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fontconfig: Enable color emoji as a fallback
Date: Thu, 15 Oct 2020 21:26:48 +0000
Message-ID: <86601.c709599826@nixpkgs.nixlore.dev>
In-Reply-To: <86601@nixpkgs.nixlore.dev>
References: <86601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86601#issuecomment-709599826
X-GitHub-Login: hpfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I looked at the [docs](https://www.freedesktop.org/software/fontconfig/fontconfig-user.html) and it looks like `binding` has something to do with language. I removed that and it still seemed to work, so I don't even know if that affects anything.
