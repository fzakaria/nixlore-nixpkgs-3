From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: json-glib-1.2.0 not installing on Darwin
Date: Tue, 12 Jul 2016 20:41:55 +0000
Message-ID: <16615.c232174054@nixpkgs.nixlore.dev>
In-Reply-To: <16615@nixpkgs.nixlore.dev>
References: <16615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16615#issuecomment-232174054
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it should be: `nix-env -i json-glib -I nixpkgs=~/nixpkgs`
