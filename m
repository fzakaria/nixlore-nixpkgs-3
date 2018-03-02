From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add enableIfSupported helper
Date: Fri, 02 Mar 2018 17:56:44 +0000
Message-ID: <36226.c369999780@nixpkgs.nixlore.dev>
In-Reply-To: <36226@nixpkgs.nixlore.dev>
References: <36226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36226#issuecomment-369999780
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My reading of the `src/libexpr/get-drvs.cc` file (namely, the `static bool getDerivation` function) is that it is exactly the same as the `tryEval` function.
