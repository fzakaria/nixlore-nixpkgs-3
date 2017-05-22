From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swap: extend randomEncryption to plainOpen and ability to select cipher
Date: Mon, 22 May 2017 22:57:39 +0000
Message-ID: <25999.c303242407@nixpkgs.nixlore.dev>
In-Reply-To: <25999@nixpkgs.nixlore.dev>
References: <25999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25999#issuecomment-303242407
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could use `coerceTo` from #21875 for backwards-compatibility.

But LGTM otherwise. I like the change from LUKS to plain mode. :+1:
