From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] experimental/multiple-versions-in-one-file
Date: Sun, 05 May 2013 14:49:50 +0000
Message-ID: <310.c17452792@nixpkgs.nixlore.dev>
In-Reply-To: <310@nixpkgs.nixlore.dev>
References: <310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310#issuecomment-17452792
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lets see if developers put this to good use. Any objections? @MarcWeber how about my suggestion "replacing mkDerivation (mergeAttrsByVersion $PARAMS) with versionedDerivation $PARAMS" to make it look nicer and more self-descriptive?
