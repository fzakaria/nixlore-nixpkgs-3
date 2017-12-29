From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxmaxima: 15.04.0 -> 17.10.1
Date: Fri, 29 Dec 2017 08:23:17 +0000
Message-ID: <31657.c354414642@nixpkgs.nixlore.dev>
In-Reply-To: <31657@nixpkgs.nixlore.dev>
References: <31657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31657#issuecomment-354414642
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@8573 Ah, sorry. This is how it reports its version when it is built with [autotools](https://github.com/andrejv/wxmaxima/blob/Version-17.10.1/configure.ac#L4); we should switch to [cmake](https://github.com/andrejv/wxmaxima/blob/Version-17.10.1/CMakeLists.txt#L4).
