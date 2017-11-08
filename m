From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] php: add config.php.mysqlnd option
Date: Wed, 08 Nov 2017 01:27:53 +0000
Message-ID: <31170.c342679925@nixpkgs.nixlore.dev>
In-Reply-To: <31170@nixpkgs.nixlore.dev>
References: <31170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31170#issuecomment-342679925
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A downside of your approach is that `config.php.mysqld` is set aside from other configuration options and is not as easily discoverable. I have not seen `composableDerivation` machinery before, and I was not able to achieve what you are trying to do here with it. @MarcWeber, could you help us?
