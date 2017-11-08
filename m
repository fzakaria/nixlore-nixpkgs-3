From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Something happened to some part of font rendering on 17.09
Date: Wed, 08 Nov 2017 09:26:58 +0000
Message-ID: <31294.c342759662@nixpkgs.nixlore.dev>
In-Reply-To: <31294@nixpkgs.nixlore.dev>
References: <31294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31294#issuecomment-342759662
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've confirmed that XTerm with the given config currently looks as described, with unexpectedly large intervals between letters. Downgrading Iosevka to 1.4.2 (as it was in 17.03) solves this issue.
