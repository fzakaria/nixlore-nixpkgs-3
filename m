From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ckb-next service: apply udev rules provided by package
Date: Mon, 29 Jun 2020 04:48:52 +0000
Message-ID: <60263.r438883878@nixpkgs.nixlore.dev>
In-Reply-To: <60263@nixpkgs.nixlore.dev>
References: <60263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60263#pullrequestreview-438883878
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks like this PR breaks the build of ckb-next. Probably the postPatch needs to be tweaked.
