From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd, libfprint : update to 1.90.1
Date: Sat, 29 Feb 2020 18:07:07 +0000
Message-ID: <75435.c592975202@nixpkgs.nixlore.dev>
In-Reply-To: <75435@nixpkgs.nixlore.dev>
References: <75435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75435#issuecomment-592975202
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LEXUGE : While being an issue on upstream, the way I pass the path to the derivation seems to be broken as is. I'm not sure why it works on my side, probably because I have a state directory that is populated by many tries of many versions while working on the derivation.
