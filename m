From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phantomjs2: set QT_QPA_PLATFORM to allow use in daemons
Date: Sat, 20 Jan 2018 06:08:37 +0000
Message-ID: <34069.c359148787@nixpkgs.nixlore.dev>
In-Reply-To: <34069@nixpkgs.nixlore.dev>
References: <34069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34069#issuecomment-359148787
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Better is to wait for phantomjs v2.1.3 which includes internal fix https://github.com/ariya/phantomjs/commit/db349b493d7b8fc412fee26ed7ecb501626a5c04

I'll leave this open since I have no idea how long until 2.1.3 is released

if anybody hits the issue though the commit in this PR can be cherry picked
