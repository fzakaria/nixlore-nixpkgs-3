From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: Expose pname & version in meta
Date: Sun, 29 Mar 2020 07:51:42 +0000
Message-ID: <68620.c605599680@nixpkgs.nixlore.dev>
In-Reply-To: <68620@nixpkgs.nixlore.dev>
References: <68620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68620#issuecomment-605599680
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that, when `pname` is explicitly passed, we should check that `parseDrvName pname` return an empty `version`.
