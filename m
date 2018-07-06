From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-autoindex: 2018-06-28 -> 0.6.1
Date: Fri, 06 Jul 2018 20:58:00 +0000
Message-ID: <43126.c403145149@nixpkgs.nixlore.dev>
In-Reply-To: <43126@nixpkgs.nixlore.dev>
References: <43126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43126#issuecomment-403145149
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, thanks. Having to specify `python36Packages.requests,python27Packages.requests: 1.0.0 -> 2.0.0` doesn't seem very practical compared to just `pythonPackages` or `python{2,3}Packages`.
