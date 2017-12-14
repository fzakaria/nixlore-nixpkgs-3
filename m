From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cutemaze: init at 1.2.1
Date: Thu, 14 Dec 2017 12:08:34 +0000
Message-ID: <32646.c351693314@nixpkgs.nixlore.dev>
In-Reply-To: <32646@nixpkgs.nixlore.dev>
References: <32646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32646#issuecomment-351693314
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added a missing dependency on qttools (translations were not building) and added support for darwin (upstream does not define what to install on Darwin).
