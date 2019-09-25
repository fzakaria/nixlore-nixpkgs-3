From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epson-escpr2: 1.0.29 -> 1.1.1
Date: Wed, 25 Sep 2019 05:59:05 +0000
Message-ID: <69376.c534866601@nixpkgs.nixlore.dev>
In-Reply-To: <69376@nixpkgs.nixlore.dev>
References: <69376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69376#issuecomment-534866601
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just FYI - the binary RPM is signed with keys available on SKS, the source archive is unfortunately not;

```
$ rpm -K -v epson-inkjet-printer-escpr2-1.1.1-1lsb3.2.src.rpm
epson-inkjet-printer-escpr2-1.1.1-1lsb3.2.src.rpm:
    Header SHA1 digest: OK
    MD5 digest: OK

$ rpm -K -v epson-inkjet-printer-escpr2-1.1.1-1lsb3.2.x86_64.rpm
epson-inkjet-printer-escpr2-1.1.1-1lsb3.2.x86_64.rpm:
    Header V4 DSA/SHA1 Signature, key ID 8aa65d56: OK
    Header SHA1 digest: OK
    V4 DSA/SHA1 Signature, key ID 8aa65d56: OK
    MD5 digest: OK
```
