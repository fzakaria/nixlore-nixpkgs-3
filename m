From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pygtk: cannot import gtk
Date: Wed, 18 Dec 2019 15:51:31 +0000
Message-ID: <75820.c567090806@nixpkgs.nixlore.dev>
In-Reply-To: <75820@nixpkgs.nixlore.dev>
References: <75820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75820#issuecomment-567090806
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I believe @FRidh has mentioned many times, what's in the OP is incorrect. People should use `withPackages` for this.
