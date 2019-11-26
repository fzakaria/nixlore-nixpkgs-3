From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.m2crypto: conditional `typing` dep
Date: Tue, 26 Nov 2019 00:11:45 +0000
Message-ID: <74190.c558399314@nixpkgs.nixlore.dev>
In-Reply-To: <74190@nixpkgs.nixlore.dev>
References: <74190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74190#issuecomment-558399314
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually, you can have clashes with having typing installed >=3.6, so it's good to remove this, ty
