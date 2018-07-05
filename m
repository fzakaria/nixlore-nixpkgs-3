From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: while setting up the build environment: getting attributes of path '/etc/hosts': Permission denied
Date: Thu, 05 Jul 2018 16:16:44 +0000
Message-ID: <41651.c402776245@nixpkgs.nixlore.dev>
In-Reply-To: <41651@nixpkgs.nixlore.dev>
References: <41651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41651#issuecomment-402776245
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon Thank you for trying the latest nixos-unstable. A suggestion I have for you is to try simplifying your configuration until you figure out which part of it is causing the error. You could start by combining all your configuration into one file and then remove half of it and binary search your way to what line is causing the problem.
