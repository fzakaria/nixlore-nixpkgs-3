From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Mon, 25 May 2020 09:49:05 +0000
Message-ID: <76542.c633486038@nixpkgs.nixlore.dev>
In-Reply-To: <76542@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#issuecomment-633486038
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat the staging branch seems to be broken, so testing there isn't possible: https://github.com/NixOS/nixpkgs/pull/87814#issuecomment-633482635

I propose rebasing against master, and directing the PR there.

We also need to update the release notes to include the hostname restrictions from  fc7a9b8.
