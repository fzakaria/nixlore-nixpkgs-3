From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresql: Move socket dir to /run/postgresql
Date: Sun, 12 May 2019 12:35:48 +0000
Message-ID: <57677.c491591866@nixpkgs.nixlore.dev>
In-Reply-To: <57677@nixpkgs.nixlore.dev>
References: <57677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57677#issuecomment-491591866
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tilpner another reason to run systemd-tmpfiles as part of sysinit.target, before every other "regular" service ;-)

see https://github.com/NixOS/nixpkgs/pull/56265#issuecomment-487936452 and following.

cc @aanderse @erikarvstedt
