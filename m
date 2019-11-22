From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix mariadb drivers
Date: Fri, 22 Nov 2019 22:51:58 +0000
Message-ID: <73928.c557723609@nixpkgs.nixlore.dev>
In-Reply-To: <73928@nixpkgs.nixlore.dev>
References: <73928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73928#issuecomment-557723609
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libmysqlclient` is no longer being referenced so you should remove it. This will also make the backport to `19.09` easier.
