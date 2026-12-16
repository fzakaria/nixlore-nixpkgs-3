From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/chromium: copy policy files to preserve reload mtimes
Date: Wed, 16 Dec 2026 17:26:55 +0000
Message-ID: <581819.c7779654901@nixpkgs.nixlore.dev>
In-Reply-To: <581819@nixpkgs.nixlore.dev>
References: <581819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581819#issuecomment-7779654901
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @emilylange and @networkException, could you take a look when you have a chance? I’d especially appreciate a review of the switch from store symlinks to copied policy files. The goal is to keep Chromium from briefly seeing an empty extension policy during activation. Thanks!
