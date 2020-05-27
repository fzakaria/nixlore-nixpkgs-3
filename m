From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Wed, 27 May 2020 21:38:05 +0000
Message-ID: <76542.c634955788@nixpkgs.nixlore.dev>
In-Reply-To: <76542@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#issuecomment-634955788
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to `man hostname.5`, that file should not contain the domain.
