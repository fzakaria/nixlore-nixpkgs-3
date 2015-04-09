From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Force cmake to only search for packages in buildInputs
Date: Thu, 09 Apr 2015 14:40:40 +0000
Message-ID: <7141.c91251058@nixpkgs.nixlore.dev>
In-Reply-To: <7141@nixpkgs.nixlore.dev>
References: <7141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7141#issuecomment-91251058
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to apply this to `staging`, but it seems it can cause some build failures. For example, `kf58.kwallet` fails to build because cmake does not find some internal dependencies between components of that package. Do you know why that might be?
