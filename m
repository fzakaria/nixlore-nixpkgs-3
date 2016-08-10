From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdds: 0.12.1 -> 1.2.1
Date: Wed, 10 Aug 2016 13:50:02 +0000
Message-ID: <17619.c238872257@nixpkgs.nixlore.dev>
In-Reply-To: <17619@nixpkgs.nixlore.dev>
References: <17619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17619#issuecomment-238872257
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the versions of `libreoffice` currently in the repository do not build with `mdds-1.2.1`, I am keeping `mdds-0.12.1` and adding it explicitly as a dependency for libreoffice.

But more recent versions of libreoffice needs at least `mdds-1.2.0` and this is the primary reason I want to update mdds: to enable updating libreoffice.
