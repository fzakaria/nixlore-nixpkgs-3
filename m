From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libnatspec.x86_64-darwin can't find libiconv
Date: Wed, 02 May 2018 20:32:22 +0000
Message-ID: <39017.c386111363@nixpkgs.nixlore.dev>
In-Reply-To: <39017@nixpkgs.nixlore.dev>
References: <39017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39017#issuecomment-386111363
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the setup hook was not being applied:

ee08469d6cf45eaa9d592c097f154cd225fdb982
