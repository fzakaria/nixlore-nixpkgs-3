From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: Check syntax also at build time
Date: Mon, 05 Mar 2018 14:55:10 +0000
Message-ID: <35395.c370444487@nixpkgs.nixlore.dev>
In-Reply-To: <35395@nixpkgs.nixlore.dev>
References: <35395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35395#issuecomment-370444487
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or the time might be passed as an argument of the evaluation

This would certainly work.

I'd go step by step though: Keeping this issue about syntax validity (I think we all want that), and if we want time checks, put that into a different issue.
