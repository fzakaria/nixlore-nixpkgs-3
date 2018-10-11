From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing a lot of translation in plasma5-based system.
Date: Thu, 11 Oct 2018 10:25:39 +0000
Message-ID: <37741.c428903866@nixpkgs.nixlore.dev>
In-Reply-To: <37741@nixpkgs.nixlore.dev>
References: <37741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37741#issuecomment-428903866
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You also need `environment.extraOutputsToInstall = ["out"];` since a lot of these frameworks have their locale stuff in the `out` output but `bin` as their default output.
