From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libc is broken
Date: Thu, 13 Dec 2018 18:51:19 +0000
Message-ID: <51939.c447078548@nixpkgs.nixlore.dev>
In-Reply-To: <51939@nixpkgs.nixlore.dev>
References: <51939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51939#issuecomment-447078548
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most likely the version google-chrome was compiled with is incompatible with our version. I would recommend just using chromium. IMO we should get rid of these binary-only packages.
