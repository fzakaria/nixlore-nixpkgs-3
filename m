From: "scdas141" <scdas141@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
Date: Fri, 30 Jun 2017 09:25:48 +0000
Message-ID: <16327.c312220518@nixpkgs.nixlore.dev>
In-Reply-To: <16327@nixpkgs.nixlore.dev>
References: <16327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16327#issuecomment-312220518
X-GitHub-Login: scdas141
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved this issue for me as well, by installing 'at-spi2-core' package in Siduction 17.10 patience (based on Debian testing/unstable)..

Thanks...
