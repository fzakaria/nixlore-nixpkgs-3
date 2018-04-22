From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [18.03]: rustc build broken on i686
Date: Sun, 22 Apr 2018 09:35:11 +0000
Message-ID: <39110.c383368138@nixpkgs.nixlore.dev>
In-Reply-To: <39110@nixpkgs.nixlore.dev>
References: <39110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39110#issuecomment-383368138
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it was just a transient problem.

Officially we currently don't "guarantee" i686 support (except for packages like wine).  It's more like there's not enough interest to keep it in a good shape, but certainly feel free to improve on that (anyone).  There are a few open issues, e.g. https://github.com/NixOS/nixpkgs/issues/36947
