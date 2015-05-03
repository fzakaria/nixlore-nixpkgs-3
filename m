From: "KaiSforza" <KaiSforza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencv pulling in impure paths
Date: Sun, 03 May 2015 23:14:59 +0000
Message-ID: <6925.c98554953@nixpkgs.nixlore.dev>
In-Reply-To: <6925@nixpkgs.nixlore.dev>
References: <6925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6925#issuecomment-98554953
X-GitHub-Login: KaiSforza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some investigation, and an extreme lack of documentation on opencv's part, you can use some options to cmake to tell it to look in the correct paths. Will submit a pull request when I make sure things build.
