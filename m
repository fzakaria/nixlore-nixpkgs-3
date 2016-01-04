From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Vulnerability Scanner
Date: Mon, 04 Jan 2016 23:10:04 +0000
Message-ID: <12035.c168840361@nixpkgs.nixlore.dev>
In-Reply-To: <12035@nixpkgs.nixlore.dev>
References: <12035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12035#issuecomment-168840361
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yes, I meant that even if there's a patch for it, we should still remove it after some time. There's always the possibility for more security issues that just aren't getting reported anymore. Anything that is used by enough people is usually forked into a new project, which could then be packaged as a replacement (e.g. XChat -> hexchat).
