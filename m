From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package darling
Date: Sun, 23 Apr 2023 15:56:47 +0000
Message-ID: <38628.c1519098569@nixpkgs.nixlore.dev>
In-Reply-To: <38628@nixpkgs.nixlore.dev>
References: <38628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38628#issuecomment-1519098569
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seem to be packaged by @matthewbauer, but only for macOS. If i understand the project correctly, that makes no sense. We want it on linux, to run macOS apps.

@matthewbauer What's the purpose of `darwing.darling`? If it is only the sandbox part of Darling, a new name like `darling-sandbox` would bring less confusion.

Update: Opened PR #228113 to do the renaming.
