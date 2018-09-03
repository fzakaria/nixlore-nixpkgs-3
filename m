From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systrayhelper: init at 0.0.3
Date: Mon, 03 Sep 2018 20:06:59 +0000
Message-ID: <45997.c418186178@nixpkgs.nixlore.dev>
In-Reply-To: <45997@nixpkgs.nixlore.dev>
References: <45997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45997#issuecomment-418186178
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the date, you should use the date of the corresponding commit for example to keep the derivation deterministic. Otherwise, we would have to rebuild it every time.
