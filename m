From: "meiersi-da" <meiersi-da@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fsevents node module segfaults on OS X
Date: Tue, 28 Jun 2016 05:20:32 +0000
Message-ID: <15765.c228951002@nixpkgs.nixlore.dev>
In-Reply-To: <15765@nixpkgs.nixlore.dev>
References: <15765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15765#issuecomment-228951002
X-GitHub-Login: meiersi-da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't manage to apply the fix in #12346, but I've found that I can just tell `watchdog` to use polling, which works fine enough for now.
