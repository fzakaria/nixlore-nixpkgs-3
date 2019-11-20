From: "silviogutierrez" <silviogutierrez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build ios-deploy on macos 10.14
Date: Wed, 20 Nov 2019 19:23:51 +0000
Message-ID: <65387.c556277943@nixpkgs.nixlore.dev>
In-Reply-To: <65387@nixpkgs.nixlore.dev>
References: <65387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65387#issuecomment-556277943
X-GitHub-Login: silviogutierrez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue for me. Can also reproduce if you just do:

`nix-env -p nodejs-12_x`

and try to install using `npm install ios-deploy`.
