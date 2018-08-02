From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tomcat: correct type specification for virtualHosts
Date: Thu, 02 Aug 2018 20:59:32 +0000
Message-ID: <44365.c410066181@nixpkgs.nixlore.dev>
In-Reply-To: <44365@nixpkgs.nixlore.dev>
References: <44365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44365#issuecomment-410066181
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in the issue, the `webapps` option being a list of packaging is somewhat limiting. Can you change this to a list of paths instead? Same as how you defined the `webapps` option in your changes. Packages are always auto-converted to paths when necessary, so backwards compatibility won't be a problem.
