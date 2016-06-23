From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: imagemagick cannot convert from pdf to png
Date: Thu, 23 Jun 2016 14:00:07 +0000
Message-ID: <16454.c228058963@nixpkgs.nixlore.dev>
In-Reply-To: <16454@nixpkgs.nixlore.dev>
References: <16454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16454#issuecomment-228058963
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we really want to pull `ghostscript` into the closure for `imagemagick`? It's a pretty big dependency.
