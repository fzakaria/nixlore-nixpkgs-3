From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use a newer transformers/mtl than the one bundled with GHC
Date: Tue, 13 Jan 2015 14:10:09 +0000
Message-ID: <5649.c69748699@nixpkgs.nixlore.dev>
In-Reply-To: <5649@nixpkgs.nixlore.dev>
References: <5649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5649#issuecomment-69748699
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If overriding core packages works fine, then why does your amazonka environment specify `doCheck = false`?
