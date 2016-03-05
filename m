From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bringing up aarch64 target
Date: Sat, 05 Mar 2016 18:08:39 +0000
Message-ID: <13042.c192699909@nixpkgs.nixlore.dev>
In-Reply-To: <13042@nixpkgs.nixlore.dev>
References: <13042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13042#issuecomment-192699909
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the benefit of building that? The result functions in exactly the same way as the cross-built bootstrap tools except it has a downside of not being buildable in Hydra.
