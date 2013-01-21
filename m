From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python offlineDistutils and purity
Date: Mon, 21 Jan 2013 10:57:28 +0000
Message-ID: <271.c12492957@nixpkgs.nixlore.dev>
In-Reply-To: <271@nixpkgs.nixlore.dev>
References: <271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271#issuecomment-12492957
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cillianderoiste: exactly, offlineDistutils is used and should work. '--no-deps' is only used for individual packages that need to work around circular dependencies.
