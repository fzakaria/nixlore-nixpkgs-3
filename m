From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.acme timeout because services.nginx takes time to start
Date: Mon, 09 Mar 2020 08:05:48 +0000
Message-ID: <81842.c596384833@nixpkgs.nixlore.dev>
In-Reply-To: <81842@nixpkgs.nixlore.dev>
References: <81842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81842#issuecomment-596384833
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However; isn't what we want here `Before=` instead? We want to guarentee that `nginx` is running _before_ the certificate request is fired off. So adding a `Before=acme-${cert}.service` to `nginx.service` might work?

Absolutely, that is what I meant but I wrote it wrongly.
