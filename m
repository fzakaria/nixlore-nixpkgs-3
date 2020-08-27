From: "maxxk" <maxxk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edb: init at 1.3.0
Date: Thu, 27 Aug 2020 18:08:52 +0000
Message-ID: <58962.c682107909@nixpkgs.nixlore.dev>
In-Reply-To: <58962@nixpkgs.nixlore.dev>
References: <58962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58962#issuecomment-682107909
X-GitHub-Login: maxxk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried it with nix-review and this issue [#58962 (comment)](https://github.com/NixOS/nixpkgs/pull/58962#issuecomment-481521588) makes it nearly unusable...

You mean plugin path? Probably you have a local config file with plugin path from previous version? If you remove plugin path entry from config file (or remove/rename config file itself) it should work. If it doesn't, there is probably a problem with my code.
