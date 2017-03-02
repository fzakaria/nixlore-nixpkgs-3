From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm-quote-tools: 1.0.2 -> 1.0.3
Date: Thu, 02 Mar 2017 09:45:14 +0000
Message-ID: <23351.c283605860@nixpkgs.nixlore.dev>
In-Reply-To: <23351@nixpkgs.nixlore.dev>
References: <23351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23351#issuecomment-283605860
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tpm_mkaik seems to miss a openssl reference:

``` 
tpm_mkaik: error while loading shared libraries: libcrypto.so.1.0.0: cannot open shared object file: No such file or directory
```
