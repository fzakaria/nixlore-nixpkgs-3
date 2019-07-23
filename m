From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.fipy: init at 3.3
Date: Tue, 23 Jul 2019 17:10:50 +0000
Message-ID: <65035.c514300559@nixpkgs.nixlore.dev>
In-Reply-To: <65035@nixpkgs.nixlore.dev>
References: <65035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65035#issuecomment-514300559
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wd15 remove the [WIP] tag. Looks like this PR ready to go (aside from the darwin issue). If you want you could set `platforms = platforms.linux;` in meta to limit builds to only linux. Not sure if you have confirmed support for osx
