From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: psc-package fails to install on unstable
Date: Thu, 04 Apr 2019 13:38:16 +0000
Message-ID: <37374.c479900502@nixpkgs.nixlore.dev>
In-Reply-To: <37374@nixpkgs.nixlore.dev>
References: <37374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37374#issuecomment-479900502
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing because `psc-package` builds on `master` (b306b4cf1a9709dd8e671af6ebf75151e359e54f)
```
$ nix-build -A psc-package
/nix/store/srbm5b5a1vr4yh36001d8s8sz9cyw83v-psc-package-0.5.1
```
