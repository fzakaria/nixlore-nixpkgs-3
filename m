From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docbook-xml 4.1.2 doesn't cross compile
Date: Wed, 21 Nov 2018 01:57:06 +0000
Message-ID: <50865.c440499818@nixpkgs.nixlore.dev>
In-Reply-To: <50865@nixpkgs.nixlore.dev>
References: <50865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50865#issuecomment-440499818
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  6   nativeBuildInputs = [ unzip gnused findXMLCatalogs ];
  7   # propagatedNativeBuildInputs = [ findXMLCatalogs ];            
```

The above seems to fix the problem but not sure about propagated stuff. Also, gnused is missing in deps (why?).
