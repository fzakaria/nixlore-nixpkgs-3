From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenSSL closure size increase
Date: Wed, 22 Aug 2018 11:02:27 +0000
Message-ID: <45460.c414994951@nixpkgs.nixlore.dev>
In-Reply-To: <45460@nixpkgs.nixlore.dev>
References: <45460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45460#issuecomment-414994951
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This string should adapted to not include the full gcc wrapper path.
https://github.com/openssl/openssl/blob/8a8d9e190533ee41e8b231b18c7837f98f1ae231/crypto/cversion.c#L27
