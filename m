From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitHub output changed -- cannot build lua-mode
Date: Mon, 28 Jan 2019 10:04:18 +0000
Message-ID: <54641.c458067004@nixpkgs.nixlore.dev>
In-Reply-To: <54641@nixpkgs.nixlore.dev>
References: <54641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54641#issuecomment-458067004
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you had it installed before and still have the source in /nix/store you can also just diff it with the new source.

Btw, the rejected #49862 simplifies such things a lot (if you keep it applied for a while).
