From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tinc: Fix tinc cli wrapper for tinc 1.0
Date: Sun, 17 Sep 2017 08:49:09 +0000
Message-ID: <29479.c330030178@nixpkgs.nixlore.dev>
In-Reply-To: <29479@nixpkgs.nixlore.dev>
References: <29479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29479#issuecomment-330030178
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth Pushed a new version. Based on `versionAtLeast 1.1pre` (learned that 1.1 > 1.1pre15), I don't generate the wrapper at all for tinc 1.0, as I cant see any use for tincd when the service is already running.
