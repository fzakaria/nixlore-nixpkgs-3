From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitHub: add fetchSubmodules option
Date: Fri, 18 Nov 2016 17:19:49 +0000
Message-ID: <20518.c261588475@nixpkgs.nixlore.dev>
In-Reply-To: <20518@nixpkgs.nixlore.dev>
References: <20518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20518#issuecomment-261588475
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It won't get slower, as the default value for `fetchSubmodules` is `false`. So basically, this patch makes it convenient to use `fetchFromGitHub` all over the place.
