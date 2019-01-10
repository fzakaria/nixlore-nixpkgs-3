From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.xml2rfc: fix build
Date: Thu, 10 Jan 2019 02:06:19 +0000
Message-ID: <53724.c452942965@nixpkgs.nixlore.dev>
In-Reply-To: <53724@nixpkgs.nixlore.dev>
References: <53724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53724#issuecomment-452942965
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing warnings like
```
WARNING: Unable to find a suitible cache directory to write to, trying the following directories:
  /var/cache/xml2rfc
  /homeless-shelter/.cache/xml2rfc
Try giving a specific directory with --cache.
```
when the tests are ran. Not sure if it's important.

Also seeing `six` in `requirements.txt` and it's missing here.
