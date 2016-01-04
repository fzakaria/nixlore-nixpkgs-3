From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_This_fixes_bug_#10825_for_hexchat._Hexchat_load?= =?utf-8?q?s_enchant_library_at_=E2=80=A6?=
Date: Mon, 04 Jan 2016 20:35:26 +0000
Message-ID: <12082.c168798788@nixpkgs.nixlore.dev>
In-Reply-To: <12082@nixpkgs.nixlore.dev>
References: <12082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12082#issuecomment-168798788
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

XChat should just be removed, the last official release was way before [CVE-2011-5129](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2011-5129) went public and nobody ever patched it in nixpkgs.
