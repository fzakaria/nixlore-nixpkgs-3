From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [wip] codesigning on Darwin
Date: Mon, 09 Apr 2018 19:28:09 +0000
Message-ID: <38624.r110585374@nixpkgs.nixlore.dev>
In-Reply-To: <38624@nixpkgs.nixlore.dev>
References: <38624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38624#pullrequestreview-110585374
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is great! But I'm not sure if it makes sense to sign binaries from inside a build. It's an impurity and allowing any untrusted user to sign binaries doesn't sound safe to me (if that's even possible).
