From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [darwin] Security fixes
Date: Thu, 12 Apr 2018 20:04:27 +0000
Message-ID: <38865.c380927911@nixpkgs.nixlore.dev>
In-Reply-To: <38865@nixpkgs.nixlore.dev>
References: <38865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38865#issuecomment-380927911
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. I forgot it doesn't use xcbuild. Fixing should be easy though, just export these two: ```SYMROOT="$PWD/Products"; OBJROOT="$PWD/Intermediates";```
