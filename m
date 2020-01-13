From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectral: unstable 2019-08-30 -> 817, olm: cmake+clean
Date: Mon, 13 Jan 2020 20:41:42 +0000
Message-ID: <76767.c573860521@nixpkgs.nixlore.dev>
In-Reply-To: <76767@nixpkgs.nixlore.dev>
References: <76767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76767#issuecomment-573860521
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rev/version/ref-tag  was me applying the patch wrong. I'd left out the `rec` so version was empty. Turns out your "fix" was unnecessary but would've fixed my issue. Problem is, I noticed before sending the review but forgot to fix my comment, sorry about that.

Anyway, it looks good to me and is a VERY welcome upgrade, I'm running it now, no issues with upgrading or havign to delete data. Thanks! :)
