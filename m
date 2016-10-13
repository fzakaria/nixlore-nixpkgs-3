From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 13 Oct 2016 12:32:06 +0000
Message-ID: <16540.c253499851@nixpkgs.nixlore.dev>
In-Reply-To: <16540@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#issuecomment-253499851
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, boo! I guess maybe leave your things as strings for now and put a TODO next to them saying to replace them with Nix literals once `plutil` grows JSON support? Or one of us could make a PR upstream adding the JSON support. But it's not really the most pressing thing so honestly just do what you think is best 😄 either way really cool that you generate your own plists for our stuff.
