From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.03: ntpd fails to shutdown properly
Date: Tue, 07 Sep 2021 05:59:51 +0000
Message-ID: <38627.c914012657@nixpkgs.nixlore.dev>
In-Reply-To: <38627@nixpkgs.nixlore.dev>
References: <38627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38627#issuecomment-914012657
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ntpd has been broken for my this way for the longest time, switching to `timesyncd` was trivial and appears to be working well
