From: "asppsa" <asppsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: fix php-config header file paths
Date: Sun, 16 Apr 2017 14:39:36 +0000
Message-ID: <24648.c294355109@nixpkgs.nixlore.dev>
In-Reply-To: <24648@nixpkgs.nixlore.dev>
References: <24648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24648#issuecomment-294355109
X-GitHub-Login: asppsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Concerning the $PATH, in what environment is it that `php-config` and `phpize` are not present?  I have tried the following:

- `nix-env -f /path/to/nixpkgs --install php`; and
- `nix-shell -I nixpkgs=/path/to/nixpkgs -p php`
