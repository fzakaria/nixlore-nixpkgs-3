From: "mbakke" <mbakke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duplicity: 0.7.06 -> 0.7.07.1
Date: Sat, 28 May 2016 23:07:12 +0000
Message-ID: <15792.c222333817@nixpkgs.nixlore.dev>
In-Reply-To: <15792@nixpkgs.nixlore.dev>
References: <15792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15792#issuecomment-222333817
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was some wild goose chase. Several hundred tests are failing due to hard-coded paths and similar, with non-descriptive error messages. It also requires dozens of build inputs due to the sheer amount of supported backends. So enabling `doCheck` is not really feasible at this time.

Anyway, the current version works for me™ with a custom S3 endpoint.
