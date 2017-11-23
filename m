From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbgui: init at 0.9.0.1
Date: Thu, 23 Nov 2017 11:53:16 +0000
Message-ID: <31959.c346598723@nixpkgs.nixlore.dev>
In-Reply-To: <31959@nixpkgs.nixlore.dev>
References: <31959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31959#issuecomment-346598723
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor I can confirm that when `useSandbox` is enabled, I get the same error. It goes away with the fix highlighted by @Mic92. I updated my PR to include this workaround. Let me know if it works and if you have any other thoughts on this PR!
