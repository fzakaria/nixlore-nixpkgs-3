From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fpm package does not depend on rpm
Date: Wed, 04 May 2016 08:01:08 +0000
Message-ID: <15177.c216772003@nixpkgs.nixlore.dev>
In-Reply-To: <15177@nixpkgs.nixlore.dev>
References: <15177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15177#issuecomment-216772003
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, yes, it uses various tools from `$PATH`, depending on what commands you run. I know it uses `rpm` and `zip`. Maybe there are more. I wasn't sure if I should force the dependencies (I considered wrapping), so I left it as it is. For example, those who only want to build other packages than RPM &ndash; they won't need `rpmbuild`...
