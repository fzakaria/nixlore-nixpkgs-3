From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: add upstreamSystemWants option
Date: Thu, 13 Nov 2014 09:24:11 +0000
Message-ID: <3106.c62863278@nixpkgs.nixlore.dev>
In-Reply-To: <3106@nixpkgs.nixlore.dev>
References: <3106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3106#issuecomment-62863278
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again, I don't see the point in an option to disable units that systemd won't even try to start anyway.

If there actually are mount units that _fail_ then they apparently lack a Condition to prevent them from being started, which should be fixed.
