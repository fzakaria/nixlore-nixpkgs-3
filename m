From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtlocation: fix darwin build
Date: Mon, 12 Mar 2018 07:38:21 +0000
Message-ID: <36847.c372217475@nixpkgs.nixlore.dev>
In-Reply-To: <36847@nixpkgs.nixlore.dev>
References: <36847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36847#issuecomment-372217475
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess after boost 1.66 this won't be necessary: https://svn.boost.org/trac10/ticket/11622 , which is odd, because this should already be in 18.03.
