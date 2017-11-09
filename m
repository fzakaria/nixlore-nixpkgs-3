From: "jbboehr" <jbboehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] php: add config.php.mysqlnd option
Date: Thu, 09 Nov 2017 08:23:37 +0000
Message-ID: <31170.c343080831@nixpkgs.nixlore.dev>
In-Reply-To: <31170@nixpkgs.nixlore.dev>
References: <31170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31170#issuecomment-343080831
X-GitHub-Login: jbboehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A downside of your approach is that config.php.mysqld is set aside from other configuration options and is not as easily discoverable

To be completely honest, I have no idea how the `cfg` section or `composableDerivation` work. I would've added it to the `cfg` section but the enable switches need to be passed the value `mysqlnd`, and there was a precedent for passing it in in the location I chose in this PR.

> I have not seen composableDerivation machinery before, and I was not able to achieve what you are trying to do here with it.

Can you clarify what you mean by 'I was not able to achieve what you are trying to do here with it'?

Thanks for taking the time to review this PR, @orivej @Mic92
