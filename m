From: "FlorentBecker" <FlorentBecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bup: add ${git} to the $PATH of the wrapper
Date: Sun, 29 May 2016 19:43:59 +0000
Message-ID: <15691.c222378816@nixpkgs.nixlore.dev>
In-Reply-To: <15691@nixpkgs.nixlore.dev>
References: <15691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15691#issuecomment-222378816
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd rather leave it in the wrapper, as it makes for easier maintenance that way (no need to update a patch when bup releases a new version).
