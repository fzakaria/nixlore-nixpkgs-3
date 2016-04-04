From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: doesn't compile due to broken luajit/lpeg
Date: Mon, 04 Apr 2016 19:25:54 +0000
Message-ID: <14442.c205457854@nixpkgs.nixlore.dev>
In-Reply-To: <14442@nixpkgs.nixlore.dev>
References: <14442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14442#issuecomment-205457854
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a temporary workaround, reordering `buildInputs` so that `luajit` is after `lua` instead of before fixes this for me. I don't think this is a proper fix though.
