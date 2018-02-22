From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] go: 1.9.3 -> 1.10
Date: Thu, 22 Feb 2018 12:36:26 +0000
Message-ID: <35311.c367667361@nixpkgs.nixlore.dev>
In-Reply-To: <35311@nixpkgs.nixlore.dev>
References: <35311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35311#issuecomment-367667361
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a race condition. I have made a pull request here as well: https://github.com/NixOS/nixpkgs/pull/35330
I think (correct me if I am wrong) I have incorporate all changes, you have applied + darwin support.
