From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.15.1 -> 1.16.0
Date: Fri, 08 Sep 2017 20:01:09 +0000
Message-ID: <29127.c328200225@nixpkgs.nixlore.dev>
In-Reply-To: <29127@nixpkgs.nixlore.dev>
References: <29127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29127#issuecomment-328200225
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I remember now.

I hadn't wanted to push a weird hack. Can you take a look at my patchelf I am adding? That file needs to know about `libsecret` but the patchelf does not work. The `ln` does but I didn't want to PR that solution...
