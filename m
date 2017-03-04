From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.wrapPython: fix for paths with spaces
Date: Sat, 04 Mar 2017 18:00:48 +0000
Message-ID: <22962.c284168913@nixpkgs.nixlore.dev>
In-Reply-To: <22962@nixpkgs.nixlore.dev>
References: <22962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22962#issuecomment-284168913
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch looks promising -- `blink` builds now but there are still some garbage left in the derivation because of improper quoting. I'm testing the second version now.
