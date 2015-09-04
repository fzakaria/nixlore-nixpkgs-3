From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] accelio: fix i686-linux build
Date: Fri, 04 Sep 2015 00:14:57 +0000
Message-ID: <9570.c137606308@nixpkgs.nixlore.dev>
In-Reply-To: <9570@nixpkgs.nixlore.dev>
References: <9570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9570#issuecomment-137606308
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've revised the patch and this should now be ready to go. The patch also fixes all the tests and examples, so in a separate commit I've re-enabled building them and set `doCheck = true`.

I'll submit these changes upstream once I get back from vacation next week.
