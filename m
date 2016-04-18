From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 389-ds-base: fix compilation
Date: Mon, 18 Apr 2016 21:45:27 +0000
Message-ID: <14805.c211595533@nixpkgs.nixlore.dev>
In-Reply-To: <14805@nixpkgs.nixlore.dev>
References: <14805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14805#issuecomment-211595533
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `--with-foo=${foo}` getting confused by multiple outputs isn't an uncommon thing.
