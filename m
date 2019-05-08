From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: node-packages' generate.sh makes many duplicate requests
Date: Wed, 08 May 2019 04:36:25 +0000
Message-ID: <60864.c490343824@nixpkgs.nixlore.dev>
In-Reply-To: <60864@nixpkgs.nixlore.dev>
References: <60864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60864#issuecomment-490343824
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed this too, it has been this way for some time :/.  I've thought about using a caching proxy or something as a kludge-fix, but really it'd be best to avoid all the duplicate work altogether (and I'm unsure how much a role the request plays vs other work).
