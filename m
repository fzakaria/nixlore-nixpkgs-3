From: "KaiSforza" <KaiSforza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencv pulling in impure paths
Date: Mon, 04 May 2015 17:14:40 +0000
Message-ID: <6925.c98783922@nixpkgs.nixlore.dev>
In-Reply-To: <6925@nixpkgs.nixlore.dev>
References: <6925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6925#issuecomment-98783922
X-GitHub-Login: KaiSforza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They seem to be opencv specific. At least the changes that I've made. There was talk about this being generalized in #7141, but because flags can change this really only helps opencv.
