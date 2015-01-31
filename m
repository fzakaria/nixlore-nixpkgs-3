From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't activate php in httpd
Date: Sat, 31 Jan 2015 09:53:19 +0000
Message-ID: <6073.c72311609@nixpkgs.nixlore.dev>
In-Reply-To: <6073@nixpkgs.nixlore.dev>
References: <6073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6073#issuecomment-72311609
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have `services.httpd.extraModules = [ { name = "php5"; path = "${pkgs.php}/modules/libphp5.so"; } ];` in your configuration.nix ?
