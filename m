From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git does not work inside of nix-shell
Date: Tue, 07 Jun 2016 02:18:56 +0000
Message-ID: <16031.c224146928@nixpkgs.nixlore.dev>
In-Reply-To: <16031@nixpkgs.nixlore.dev>
References: <16031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16031#issuecomment-224146928
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
shellHook = ''
    export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
'';
```

will fix your problem
