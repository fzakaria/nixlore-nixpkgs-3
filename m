From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] new package: ndn-cxx
Date: Tue, 11 Nov 2014 10:02:07 +0000
Message-ID: <4933.c62525787@nixpkgs.nixlore.dev>
In-Reply-To: <4933@nixpkgs.nixlore.dev>
References: <4933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4933#issuecomment-62525787
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce the Travis failure. However, I needed to add `patchShebangs waf` to `preConfigure`.

Also, why do you point at an obscure git commit rather than a proper release?
