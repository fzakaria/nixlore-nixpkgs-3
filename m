From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing a lot of translation in plasma5-based system.
Date: Sat, 20 Oct 2018 02:38:12 +0000
Message-ID: <37741.c431542044@nixpkgs.nixlore.dev>
In-Reply-To: <37741@nixpkgs.nixlore.dev>
References: <37741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37741#issuecomment-431542044
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You also need `environment.extraOutputsToInstall = ["out"];` since a lot of these frameworks have their locale stuff in the `out` output but `bin` as their default output.

That seems like a bug; the localizations should probably go in `bin`.
