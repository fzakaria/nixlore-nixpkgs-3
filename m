From: "gdonval" <gdonval@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsigsegv: add enableSigbusFix option (fix bug related to old kernels)
Date: Fri, 25 Aug 2017 08:26:15 +0000
Message-ID: <28536.c324855931@nixpkgs.nixlore.dev>
In-Reply-To: <28536@nixpkgs.nixlore.dev>
References: <28536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28536#issuecomment-324855931
X-GitHub-Login: gdonval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis kills the building job because the log is too long (> 4MB) in the first two cases. In the 3rd, Travis errors even before trying to build libsigsegv.
