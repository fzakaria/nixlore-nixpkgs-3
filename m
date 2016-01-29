From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pre-generate fontconfig caches
Date: Fri, 29 Jan 2016 14:03:34 +0000
Message-ID: <12668.c176767408@nixpkgs.nixlore.dev>
In-Reply-To: <12668@nixpkgs.nixlore.dev>
References: <12668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12668#issuecomment-176767408
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra By a small amount: 1.4M even with aforementioned `noto-fonts-cjk` enabled. However, then all users don't have to regenerate this by themselves, saving time and space by reusing. Also, thought of window managers generating their font cache seems inelegant to me -- for example, SLIM doesn't have a home I think, and why would it have one just to store a font cache?
