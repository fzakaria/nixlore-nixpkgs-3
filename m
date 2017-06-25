From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot update, getting openldap No such file or directory
Date: Sun, 25 Jun 2017 06:03:45 +0000
Message-ID: <26806.c310884673@nixpkgs.nixlore.dev>
In-Reply-To: <26806@nixpkgs.nixlore.dev>
References: <26806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26806#issuecomment-310884673
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was able to fix it with `nix-store --verify --check-contents --repair`
