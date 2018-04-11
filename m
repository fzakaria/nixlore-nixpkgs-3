From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme service: generate a CA for self-signed certificate
Date: Wed, 11 Apr 2018 15:13:26 +0000
Message-ID: <38372.c380488769@nixpkgs.nixlore.dev>
In-Reply-To: <38372@nixpkgs.nixlore.dev>
References: <38372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38372#issuecomment-380488769
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't this be fixed upstream or is there reason to expect two certificates?
Maybe we can just patch the check out rather than adapting the module?
