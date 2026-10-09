From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: add FIPS feature for 3.x openssl
Date: Fri, 09 Oct 2026 07:03:49 +0000
Message-ID: <571493.rc4227558499@nixpkgs.nixlore.dev>
In-Reply-To: <571493.patch.ea45bc5a9a9c@nixpkgs.nixlore.dev>
References: <571493@nixpkgs.nixlore.dev> <571493.patch.ea45bc5a9a9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571493#discussion_r4227558499
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261009070349.UbD6U6AyLJ8kM8d5B9HP9GrepNHcP7K6iRQF2MZnMH8@z>

> diff --git a/pkgs/development/libraries/openssl/3.1/use-etc-ssl-certs.patch b/pkgs/development/libraries/openssl/3.1/use-etc-ssl-certs.patch

Is this patch the cause of mass rebuilds?

Is it feasible to split the mass-rebuild part into another PR?
