From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PowerDNS builds broken
Date: Wed, 28 Aug 2019 04:57:55 +0000
Message-ID: <67601.c525584322@nixpkgs.nixlore.dev>
In-Reply-To: <67601@nixpkgs.nixlore.dev>
References: <67601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67601#issuecomment-525584322
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or, actually, it's not built against openssl to begin with, but libressl... why is changing the default openssl causing it to fail tests, then...?
