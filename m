From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Tue, 08 Jan 2019 06:31:41 +0000
Message-ID: <53599.r190106619@nixpkgs.nixlore.dev>
In-Reply-To: <53599@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#pullrequestreview-190106619
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I successfully produced a wheel with `poetry build --format wheel`.

Though I'd like another set of eyes to look this over before merging.
And see how they feel about `enableParallelBuilding` here.
cc @Ma27 perhaps?

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
