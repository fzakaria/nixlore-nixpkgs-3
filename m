From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] entangled: 2.4.3 -> 2.10.0 + updated dependencies
Date: Tue, 22 Dec 2026 16:28:04 +0000
Message-ID: <605776.c7958776664@nixpkgs.nixlore.dev>
In-Reply-To: <605776@nixpkgs.nixlore.dev>
References: <605776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605776#issuecomment-7958776664
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had opened [#601583](https://github.com/NixOS/nixpkgs/pull/601583) to update to what was current at the time

Sorry, I thought I searched for 'entangled' and didn't see anything! Indeed this PR is marginally more thorough (some extra meta attributes).

However, just one moment. I have accidentally left a jupyter build dependency in repl-session. I wanted to see if it passed the tests, and it did, but I forgot to remove it.
