From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pygtk: cannot import gtk
Date: Wed, 18 Dec 2019 16:31:58 +0000
Message-ID: <75820.c567109079@nixpkgs.nixlore.dev>
In-Reply-To: <75820@nixpkgs.nixlore.dev>
References: <75820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75820#issuecomment-567109079
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice for `-p` to work correctly in Nixpkgs, but I think @FRidh had some good reasons why we can't just use a setup hook here. Something with mixing PYTHONPATH together.
