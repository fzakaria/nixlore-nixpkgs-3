From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.serversyncstorage: disable if cornice.version != 0.17
Date: Wed, 24 Apr 2019 08:54:38 +0000
Message-ID: <59884.r229978536@nixpkgs.nixlore.dev>
In-Reply-To: <59884@nixpkgs.nixlore.dev>
References: <59884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59884#pullrequestreview-229978536
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`disabled` is for non-supported Python versions. You should use `meta.broken` instead.
