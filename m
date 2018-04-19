From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update license for VSCode
Date: Thu, 19 Apr 2018 10:45:59 +0000
Message-ID: <39148.c382691249@nixpkgs.nixlore.dev>
In-Reply-To: <39148@nixpkgs.nixlore.dev>
References: <39148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39148#issuecomment-382691249
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi and thanks for your contribution!

We (nixpkgs) are not building VSCode from source but instead using binaries from Microsoft.
These binaries are NOT under the MIT license.

We need to start building it from source before we can change the license to MIT.

https://github.com/NixOS/nixpkgs/issues/26698
