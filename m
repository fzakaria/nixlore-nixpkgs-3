From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] zkg: init at 2.0.7
Date: Thu, 30 Jan 2020 23:14:29 +0000
Message-ID: <76589.c580506311@nixpkgs.nixlore.dev>
In-Reply-To: <76589@nixpkgs.nixlore.dev>
References: <76589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76589#issuecomment-580506311
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 I have a question just about Zeek on nix. how to avoid this issue which can be running Zeek correctly
error in `/nix/store/dq63rmkjs9khg4p9gw9pqk4shxn4kpm1-zeek-3.0.1/share/zeek/base/protocols/dce-rpc/./main.zeek, line 51: "redef" used but not previously defined (DPD::ignore_violations)`
can not load scripts from the base/ directory. Do I need other arguments with zeek ?
thanks
