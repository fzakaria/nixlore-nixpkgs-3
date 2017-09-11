From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.gitolite may fail to initialize if dataDir is on non-root filesystem
Date: Mon, 11 Sep 2017 13:29:38 +0000
Message-ID: <29195.c328529186@nixpkgs.nixlore.dev>
In-Reply-To: <29195@nixpkgs.nixlore.dev>
References: <29195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29195#issuecomment-328529186
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So basically we should add that RequiresMountsFor= for all services' dataDir?
