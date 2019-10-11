From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL peer certificate or SSH remote key was not OK (60)
Date: Fri, 11 Oct 2019 18:53:01 +0000
Message-ID: <70939.c541182856@nixpkgs.nixlore.dev>
In-Reply-To: <70939@nixpkgs.nixlore.dev>
References: <70939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70939#issuecomment-541182856
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I had a similar problem once. I resoled it by pointing $NIX_SSL_CERT_FILE to the certificates from `cacert` instead of the system's file. But since it works for you when you are using root, you likely have a different problem.

Did you try to repeat the test you did in https://github.com/NixOS/nixpkgs/issues/70939#issuecomment-541015879 with openssl binary provided by nixpkgs?
