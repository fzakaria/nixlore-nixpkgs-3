From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get Nix to be a supported language on travis-ci
Date: Tue, 21 Jun 2016 23:44:18 +0000
Message-ID: <15749.c227604843@nixpkgs.nixlore.dev>
In-Reply-To: <15749@nixpkgs.nixlore.dev>
References: <15749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15749#issuecomment-227604843
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the above post to use Trusty for building, but IMO it may be useful to separate "pr" building and "package set" building. This would increase the number of Travis instances from 2 to 4 but it can hopefully make some of the "out of space" and "timeout" errors disappear.
