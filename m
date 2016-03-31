From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt55.qtbase: use more system libraries
Date: Thu, 31 Mar 2016 18:39:16 +0000
Message-ID: <14340.c204070805@nixpkgs.nixlore.dev>
In-Reply-To: <14340@nixpkgs.nixlore.dev>
References: <14340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14340#issuecomment-204070805
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the patch: 654M
With: 659M

Most size is from `harfbuzz` (`pcre16` is only 500K), but `harfbuzz` is also used in `pango` which is almost ubiquitous.
