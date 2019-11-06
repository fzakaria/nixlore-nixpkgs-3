From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-efi: apply patch to fix build on armv6l
Date: Wed, 06 Nov 2019 03:15:34 +0000
Message-ID: <72819.c550123536@nixpkgs.nixlore.dev>
In-Reply-To: <72819@nixpkgs.nixlore.dev>
References: <72819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72819#issuecomment-550123536
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin You mean apply the patch conditionally? I prefer to unconditionally apply the patches were possible to indicate they are improvements to the code base and not platform-specific hacks; We've had a perception in the past that "more platforms means more mess" and harder maintenance, and I want to counter that by showing stuff gets upstreamed and the code quality goes up.
