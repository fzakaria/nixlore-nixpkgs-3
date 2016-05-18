From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchzip doesn't like tarballs containing read-only directories
Date: Wed, 18 May 2016 11:04:07 +0000
Message-ID: <15527.c219994168@nixpkgs.nixlore.dev>
In-Reply-To: <15527@nixpkgs.nixlore.dev>
References: <15527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15527#issuecomment-219994168
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should probably use some of `--no-preserve` arguments
