From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-buildtools: 0.22.0 -> 0.26.0
Date: Sun, 30 Jun 2019 23:51:06 +0000
Message-ID: <63856.c507077477@nixpkgs.nixlore.dev>
In-Reply-To: <63856@nixpkgs.nixlore.dev>
References: <63856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63856#issuecomment-507077477
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that is correct, there's also a newer mechanism `buildGoModule` but I don't think we can use that for this particular derivation because it's missing the required files: https://kalbas.it/2019/03/17/announcing-the-new-golang-infrastructure-buildgomodule/.
