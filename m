From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: albert is not working: no result for queries
Date: Sat, 11 Mar 2017 12:23:48 +0000
Message-ID: <23710.c285863485@nixpkgs.nixlore.dev>
In-Reply-To: <23710@nixpkgs.nixlore.dev>
References: <23710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23710#issuecomment-285863485
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! But be aware that this is more a workaround than a real fix, as using the `-p` flag with the PR version will override the one passed in `--add-flags` and shadow the default plugins.

Ideally, this should be adressed upstream by providing a more flexible way to point plugins like a dedicated environment variable.
