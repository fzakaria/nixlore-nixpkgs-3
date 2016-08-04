From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium won't start under a grsecurity kernel
Date: Thu, 04 Aug 2016 15:57:44 +0000
Message-ID: <17460.c237598389@nixpkgs.nixlore.dev>
In-Reply-To: <17460@nixpkgs.nixlore.dev>
References: <17460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17460#issuecomment-237598389
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`unshare -U` works in the non-grsec NixOS vm but fails in the grsec enabled one ... I've never seen anything about that in the grsec docs, so this is news to me.
