From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Django 1.8 is EOL
Date: Sat, 22 Dec 2018 14:41:01 +0000
Message-ID: <52679.c449575032@nixpkgs.nixlore.dev>
In-Reply-To: <52679@nixpkgs.nixlore.dev>
References: <52679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52679#issuecomment-449575032
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's also insecure since we didn't update it to 1.8.19:
- https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2018-7536
- https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2018-7537

cc @basvandijk
