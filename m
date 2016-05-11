From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dosfstools: upgrade is causing tests failures
Date: Wed, 11 May 2016 23:26:29 +0000
Message-ID: <15394.c218619460@nixpkgs.nixlore.dev>
In-Reply-To: <15394@nixpkgs.nixlore.dev>
References: <15394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15394#issuecomment-218619460
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @dezgeg who seems to have a solution involving `export MTOOLS_SKIP_CHECK=1`
