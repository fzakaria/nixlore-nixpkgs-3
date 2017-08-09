From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv-setup: use `set -u`
Date: Wed, 09 Aug 2017 21:11:21 +0000
Message-ID: <28057.c321382632@nixpkgs.nixlore.dev>
In-Reply-To: <28057@nixpkgs.nixlore.dev>
References: <28057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28057#issuecomment-321382632
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry if this observation is not well informed, but why are `set +u` and `set -u` so distant from each other? Couldn't they just wrap pieces of code that need them, such that each `set +u` is obviously balanced with the next `set -u`?
