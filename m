From: "janisozaur" <janisozaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: init at 0.0.4
Date: Fri, 25 Nov 2016 06:59:08 +0000
Message-ID: <16685.c262892365@nixpkgs.nixlore.dev>
In-Reply-To: <16685@nixpkgs.nixlore.dev>
References: <16685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16685#issuecomment-262892365
X-GitHub-Login: janisozaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't require i686 anymore, so you can target native package, which I assume in most cases would be x86_64
