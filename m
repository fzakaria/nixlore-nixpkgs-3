From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Packaging PyCharm IDE
Date: Mon, 07 Jul 2014 07:42:10 +0000
Message-ID: <3198.c48148988@nixpkgs.nixlore.dev>
In-Reply-To: <3198@nixpkgs.nixlore.dev>
References: <3198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3198#issuecomment-48148988
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One nitpick, please merge the pycharm versions into the ideas attribute instead of creating the new pycharms attribute. Since pycham is based on idea it isn't unreasonable to keep the different versions under the same roof.
