From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchexec: init at 1.8.6
Date: Sun, 18 Feb 2018 14:12:16 +0000
Message-ID: <35103.c366518916@nixpkgs.nixlore.dev>
In-Reply-To: <35103@nixpkgs.nixlore.dev>
References: <35103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35103#issuecomment-366518916
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, from quick Google™’ing, that `_CFURLResourceIsReachable` symbol is defined in `CoreFoundation`. ¯\\\_(ツ)\_/¯

I dunno then. Removing darwin.
