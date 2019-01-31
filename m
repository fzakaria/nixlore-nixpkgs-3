From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build of NixPkgs manual is broken
Date: Thu, 31 Jan 2019 21:18:34 +0000
Message-ID: <55014.c459510021@nixpkgs.nixlore.dev>
In-Reply-To: <55014@nixpkgs.nixlore.dev>
References: <55014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55014#issuecomment-459510021
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, I believe this earlier message is closer to the root of the problem:
```
warning: failed to load external entity "functions/library/generated/strings.xml"
functions/library.xml:19: element include: XInclude error : could not load functions/library/generated/strings.xml, and no fallback was found
```
