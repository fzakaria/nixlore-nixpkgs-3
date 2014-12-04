From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: add a version of curl which knows where to find ca-bundle.crt
Date: Thu, 04 Dec 2014 11:05:40 +0000
Message-ID: <5182.c65616634@nixpkgs.nixlore.dev>
In-Reply-To: <5182@nixpkgs.nixlore.dev>
References: <5182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5182#issuecomment-65616634
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grwlf why not simply set SSL_CERT_FILE to your ca-cert file? I'm assuming you're on a nixpkgs-only install?
