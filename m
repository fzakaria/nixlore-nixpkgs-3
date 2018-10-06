From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenGL packages on master branch segfaulting when ~/.drirc is missing
Date: Sat, 06 Oct 2018 22:27:57 +0000
Message-ID: <45620.c427610749@nixpkgs.nixlore.dev>
In-Reply-To: <45620@nixpkgs.nixlore.dev>
References: <45620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45620#issuecomment-427610749
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible we'll run into this once more after master diverges more sufficiently from stable.  The impurity we do with OpenGL might behave like that...
