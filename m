From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] errbot: 5.2.0 -> 6.1.1
Date: Fri, 30 Aug 2019 17:18:43 +0000
Message-ID: <67781.c526680726@nixpkgs.nixlore.dev>
In-Reply-To: <67781@nixpkgs.nixlore.dev>
References: <67781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67781#issuecomment-526680726
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

noticed that installing the `pyside` extra included the qt4 closure... removed it to save 600MB
