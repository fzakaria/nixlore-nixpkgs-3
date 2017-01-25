From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Coq package questions
Date: Wed, 25 Jan 2017 13:37:20 +0000
Message-ID: <14829.c275109337@nixpkgs.nixlore.dev>
In-Reply-To: <14829@nixpkgs.nixlore.dev>
References: <14829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14829#issuecomment-275109337
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot @jwiegley and @vbgl! If math-comp now builds fine with Coq 8.6, it could make sense to finally make it the default version (what `coq` attribute name links to).
Besides, I think that math-comp 1.6.1 is supposed to work fine with Coq 8.4, 8.5 and 8.6 so it could also make sense to use the same version in all cases.
