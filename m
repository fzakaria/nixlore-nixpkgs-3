From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinyproxy: init at 1.8.4
Date: Thu, 02 Aug 2018 12:07:24 +0000
Message-ID: <44342.c409903812@nixpkgs.nixlore.dev>
In-Reply-To: <44342@nixpkgs.nixlore.dev>
References: <44342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44342#issuecomment-409903812
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please also make sure you build packages locally with sandboxing enabled. This makes it much more likely that if it builds locally, it will also build on our CI.
