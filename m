From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bot comments are distracting
Date: Fri, 16 Mar 2018 20:49:22 +0000
Message-ID: <37181.c373840981@nixpkgs.nixlore.dev>
In-Reply-To: <37181@nixpkgs.nixlore.dev>
References: <37181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37181#issuecomment-373840981
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>- Use the "statuses API". This was already done for "eval" but not for "build" - don't know if there was a reason for doing this. You can provide text and a URL that accompanies this.

There is a reason not to use status API — the goal is to have straightforward «never merge on red status» rule, and builds can, at the very least, timeout.
