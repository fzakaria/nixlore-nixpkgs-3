From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git credential-osxkeychain does not appear to work [ darwin ]
Date: Wed, 07 Mar 2018 13:48:42 +0000
Message-ID: <36223.c371143248@nixpkgs.nixlore.dev>
In-Reply-To: <36223@nixpkgs.nixlore.dev>
References: <36223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36223#issuecomment-371143248
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes sense to me. Shouldn't we disable installing this when macOS users install git using nix though? That way we avoid confusion that it should work.
