From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.cachy: 0.2.0 -> 0.3.0
Date: Mon, 04 Nov 2019 09:46:39 +0000
Message-ID: <72445.c549280718@nixpkgs.nixlore.dev>
In-Reply-To: <72445@nixpkgs.nixlore.dev>
References: <72445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72445#issuecomment-549280718
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know. As long as poetry works directly from the source directory, I don't see any problem with it. Replacing versions is essentially the same as using `substituteInPlace` or `sed`. The big advantage here is that we're building straight from VCS. Recently I did the same for `setuptools`, `pip` and `wheel`, because that way you can test e.g. dev versions. Now, I don't think it's likely anyone will do that for `poetry`, at least not as long as its a relatively unknown project.
