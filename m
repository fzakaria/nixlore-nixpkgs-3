From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim: generate remote plugin manifest
Date: Mon, 31 Dec 2018 12:10:23 +0000
Message-ID: <53084.c450638914@nixpkgs.nixlore.dev>
In-Reply-To: <53084@nixpkgs.nixlore.dev>
References: <53084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53084#issuecomment-450638914
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The high rebuild count is because `buildVimPlugin` was touched. However the vim plugins are all extremely fast to "build".
