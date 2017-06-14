From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandas: add 'which' dependency
Date: Wed, 14 Jun 2017 19:15:18 +0000
Message-ID: <26576.c308530697@nixpkgs.nixlore.dev>
In-Reply-To: <26576@nixpkgs.nixlore.dev>
References: <26576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26576#issuecomment-308530697
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, hence why I've put it in `propagatedBuildInputs`. I think that's the right thing to do? It seems to work at least.
