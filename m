From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] claws-mail: Fix fancy plugin
Date: Sun, 13 Dec 2015 15:43:34 +0000
Message-ID: <11680.c164269315@nixpkgs.nixlore.dev>
In-Reply-To: <11680@nixpkgs.nixlore.dev>
References: <11680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11680#issuecomment-164269315
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same goes for `GIO_EXTRA_MODULES`, the wrapping is already done. Just put `glib_networking` in `buildInputs`, but that's another issue.
