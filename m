From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocketchat-2.10.5: initial commit
Date: Fri, 27 Apr 2018 23:41:08 +0000
Message-ID: <39604.c385119850@nixpkgs.nixlore.dev>
In-Reply-To: <39604@nixpkgs.nixlore.dev>
References: <39604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39604#issuecomment-385119850
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd go for try catch or something. This is typescript, and we may be looking at source map code, could be a stir into a minified spagetti. First I have to unzip/untar the asar archive, will research...
