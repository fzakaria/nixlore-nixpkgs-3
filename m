From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tex-gyre: remove unused displayName argument
Date: Mon, 06 Aug 2018 19:21:07 +0000
Message-ID: <44513.c410823406@nixpkgs.nixlore.dev>
In-Reply-To: <44513@nixpkgs.nixlore.dev>
References: <44513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44513#issuecomment-410823406
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, `tex-gyre-math` uses `displayName` attributes for `meta.longDescription`, but apparently only for `displayName` attributes defined _in its own_ file, so this PR should be OK.
