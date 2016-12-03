From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gopenvpn: init at 0.8
Date: Sat, 03 Dec 2016 07:50:26 +0000
Message-ID: <20859.c264624163@nixpkgs.nixlore.dev>
In-Reply-To: <20859@nixpkgs.nixlore.dev>
References: <20859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20859#issuecomment-264624163
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to this option, should be able to add an entry to `configureFlags` and remove the REDIRECT workaround.

```
configureFlags = ["--with-pkexec=${pkexecPath}/bin/pkexec"];
```
