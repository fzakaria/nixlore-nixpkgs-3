From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzip2: Fix cross-compilation
Date: Thu, 11 Feb 2016 13:59:48 +0000
Message-ID: <12934.c182876247@nixpkgs.nixlore.dev>
In-Reply-To: <12934@nixpkgs.nixlore.dev>
References: <12934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12934#issuecomment-182876247
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least this form can't be pushed to master directly since it's a mass rebuild. Maybe setting `patchPhase` to `null` inside `crossAttrs` could fix this without a mass rebuild.
