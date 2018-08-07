From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx module: listen directive
Date: Tue, 07 Aug 2018 15:55:41 +0000
Message-ID: <44623.c411107451@nixpkgs.nixlore.dev>
In-Reply-To: <44623@nixpkgs.nixlore.dev>
References: <44623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44623#issuecomment-411107451
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically, this is even undocumented behavior. 

Nginx documentation only specifies that it is possible to configure `listen 443;`, but not what its semantics are. 

https://nginx.org/en/docs/http/ngx_http_core_module.html#listen
