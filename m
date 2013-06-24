From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: add certificate package
Date: Mon, 24 Jun 2013 21:35:59 +0000
Message-ID: <659.c19937760@nixpkgs.nixlore.dev>
In-Reply-To: <659@nixpkgs.nixlore.dev>
References: <659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/659#issuecomment-19937760
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I agree completely. It is probably better to create a separate package for certificate packages and either use the environment variables pointed out by @viric or bake in the location as I have done here when necessary.
