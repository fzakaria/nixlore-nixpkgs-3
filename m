From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] security.sudo: introduce `package` option
Date: Thu, 02 Nov 2017 09:09:09 +0000
Message-ID: <30815.c341359336@nixpkgs.nixlore.dev>
In-Reply-To: <30815@nixpkgs.nixlore.dev>
References: <30815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30815#issuecomment-341359336
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the end you're right, packageOverrides should be used in that case. I've just seen this pattern several times now and thought this would be more convenient, but package overrides means less code to maintain :-)
