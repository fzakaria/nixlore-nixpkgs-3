From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gateone: include SSL_CERT_FILE environment
Date: Tue, 23 Feb 2016 23:17:14 +0000
Message-ID: <12628.c187959865@nixpkgs.nixlore.dev>
In-Reply-To: <12628@nixpkgs.nixlore.dev>
References: <12628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12628#issuecomment-187959865
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried it on master ? OpenSSL should now find the right CA without having to pass the environment variable.
