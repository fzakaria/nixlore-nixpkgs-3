From: "marcinfalkiewicz" <marcinfalkiewicz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allow for using LUKS devices with detached header
Date: Mon, 29 Jun 2015 15:51:41 +0000
Message-ID: <8554.c116739267@nixpkgs.nixlore.dev>
In-Reply-To: <8554@nixpkgs.nixlore.dev>
References: <8554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8554#issuecomment-116739267
X-GitHub-Login: marcinfalkiewicz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far I've tested it by booting it from USB drive with headers embedded in initrd image.

It should work for any drive as long as device containing headers is present and accessable at time stage-1 is executed.
