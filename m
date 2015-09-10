From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wordpress: allow extending Wordpress's .htaccess file
Date: Thu, 10 Sep 2015 11:27:47 +0000
Message-ID: <9773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9773
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need this so that I can increase the maximum upload size by setting:

``` nix
extraHtaccess = ''
  php_value upload_max_filesize 20M
'';
```

@qknight: you might want to look at this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9773
base-commit: af3ec14b24756c65270af943639f662dd0c871bd
