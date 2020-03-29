From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: starting multiple x sessions
Date: Sun, 29 Mar 2020 14:33:21 +0000
Message-ID: <83646.c605645854@nixpkgs.nixlore.dev>
In-Reply-To: <83646@nixpkgs.nixlore.dev>
References: <83646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83646#issuecomment-605645854
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So...some pretty big user error involved here...
I didn't know SysRq-s could be turned off individually, and I'd only been confirming with alt-sysrq-h that they are enabled. It turns out the -b sysrq is disabled by default, for example....

Edit: this change was introduced in 19.09
