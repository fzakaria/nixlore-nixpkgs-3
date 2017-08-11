From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv-setup: use `set -u`
Date: Fri, 11 Aug 2017 05:18:12 +0000
Message-ID: <28057.c321733629@nixpkgs.nixlore.dev>
In-Reply-To: <28057@nixpkgs.nixlore.dev>
References: <28057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28057#issuecomment-321733629
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a fan. All this `set +/-u` flipping around looks really brittle, plus the constant `:-}` is getting to line noise territory...
