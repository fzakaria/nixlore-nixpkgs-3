From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] odbc: begin generalizing over different driver managers
Date: Wed, 13 Sep 2017 08:59:48 +0000
Message-ID: <20960.c329104226@nixpkgs.nixlore.dev>
In-Reply-To: <20960@nixpkgs.nixlore.dev>
References: <20960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20960#issuecomment-329104226
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also currently coming to the conclusion that there is a bit of a mixture of usage of libiodbc and unixodbc, which causes me pain on a non-NixOS installation, since they are based on different environment variables and formats of `odbc.ini` and `odbcinst.ini` to specify the drivers.
I think your effort is great! Do you think that this could also be done without nixOS-modules? I'd love to make this work also on non-nixOS.
