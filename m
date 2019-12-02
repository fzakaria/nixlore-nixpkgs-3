From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.fido2 doesn't build
Date: Mon, 02 Dec 2019 02:50:06 +0000
Message-ID: <74805.c560205129@nixpkgs.nixlore.dev>
In-Reply-To: <74805@nixpkgs.nixlore.dev>
References: <74805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74805#issuecomment-560205129
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can reproduce, strange.  Good news is bumping (as I happened to do locally earlier today for other reasons, haha) seems to fix things-- can you confirm that moving to 0.8.1 as in 40ecc83d16f6c89b82870f655fe496792429fb32 fixes this?
