From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable - luks ssh unlock bug
Date: Thu, 11 Oct 2018 21:42:29 +0000
Message-ID: <47529.c429128992@nixpkgs.nixlore.dev>
In-Reply-To: <47529@nixpkgs.nixlore.dev>
References: <47529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47529#issuecomment-429128992
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the actual bug is solved #48229. I started looking into the UX issues because the new behavior confused me when I first saw it, but it really isn't a big deal once you realize how it works.
