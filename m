From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt55.qtbase: use more system libraries
Date: Thu, 31 Mar 2016 18:52:46 +0000
Message-ID: <14340.c204075617@nixpkgs.nixlore.dev>
In-Reply-To: <14340@nixpkgs.nixlore.dev>
References: <14340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14340#issuecomment-204075617
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, FWIW I think that in practice `harfbuzz` is popular enough to justify less static libraries (i.e. one place where bugs gather) -- and if `harfbuzz` is not in store already, increase is ~0.8%.

EDIT: copy-paste error.
