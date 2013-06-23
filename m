From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: add certificate package
Date: Sun, 23 Jun 2013 21:14:03 +0000
Message-ID: <659.c19881656@nixpkgs.nixlore.dev>
In-Reply-To: <659@nixpkgs.nixlore.dev>
References: <659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/659#issuecomment-19881656
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OS X doesn't come with a certificate bundle by default. This change must be explicitly enabled in the config, so it shouldn't effect anyone adversely.

Also, will these environment variables work with the php module loaded into apache?
