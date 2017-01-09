From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] RFC: More common updater script implementations
Date: Mon, 09 Jan 2017 13:13:04 +0000
Message-ID: <21766.c271281033@nixpkgs.nixlore.dev>
In-Reply-To: <21766@nixpkgs.nixlore.dev>
References: <21766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21766#issuecomment-271281033
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prefer generating separate JSON file. I should have done so for Firefox/Thunderbird. After all, we need rewrite each packages to adopt `updateScript`, which may not a simple task. We may need to write a web scraper to know the latest version. Compared to it, rewriting `default.nix` to using separate JSON file is a simple task.
