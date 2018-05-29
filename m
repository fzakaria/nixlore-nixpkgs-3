From: "pandaman64" <pandaman64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.cairocffi is broken
Date: Tue, 29 May 2018 02:45:39 +0000
Message-ID: <41183.c392637839@nixpkgs.nixlore.dev>
In-Reply-To: <41183@nixpkgs.nixlore.dev>
References: <41183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41183#issuecomment-392637839
X-GitHub-Login: pandaman64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to `git bisect`, b9219912de7ea94e7d420f3846d56a79f67be373 introduced this bug.
