From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: make machine configuration configurable
Date: Wed, 24 Apr 2019 20:50:00 +0000
Message-ID: <59225.c486420314@nixpkgs.nixlore.dev>
In-Reply-To: <59225@nixpkgs.nixlore.dev>
References: <59225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59225#issuecomment-486420314
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes if we could make cc-wrapper remove conflicting flags from `*before` (but not generally!), that sounds correct to me.
