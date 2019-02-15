From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-hardkernel: 4.14.87-153 -> 4.14.94-155
Date: Fri, 15 Feb 2019 23:52:59 +0000
Message-ID: <55845.c464252174@nixpkgs.nixlore.dev>
In-Reply-To: <55845@nixpkgs.nixlore.dev>
References: <55845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55845#issuecomment-464252174
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neither 4.14.87 nor 4.14.94 need the patch, but it was already mistakenly applied to `linux_hardkernel_4_14` in f0b8a113dd04f1b973beb1d6a1675978aa2b2cc7, which means the package is currently broken.
