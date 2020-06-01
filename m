From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages.create-react-app doesn't work
Date: Mon, 01 Jun 2020 18:13:45 +0000
Message-ID: <88712.c637023308@nixpkgs.nixlore.dev>
In-Reply-To: <88712@nixpkgs.nixlore.dev>
References: <88712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88712#issuecomment-637023308
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The copying from `/nix/store` leads to the file `yarn.lock` having no write permissions.
