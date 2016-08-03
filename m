From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium won't start under a grsecurity kernel
Date: Wed, 03 Aug 2016 14:09:48 +0000
Message-ID: <17460.c237247494@nixpkgs.nixlore.dev>
In-Reply-To: <17460@nixpkgs.nixlore.dev>
References: <17460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17460#issuecomment-237247494
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm, thanks for doing this research.

Would it make sense to set up a chromium wrapper that creates `makeWrapper` and a `.desktop` file that  invokes `chromium-browser` with the correct flag?
