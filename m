From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: all installer tests are broken
Date: Sat, 01 Sep 2018 02:06:42 +0000
Message-ID: <45866.c417825310@nixpkgs.nixlore.dev>
In-Reply-To: <45866@nixpkgs.nixlore.dev>
References: <45866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45866#issuecomment-417825310
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's 1b11fdd0df2254a762a16d04e603ba99e42169c0 or the commit right before that. I think they introduce new build-time dependencies that are not included in the VM.
