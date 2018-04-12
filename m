From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.macpack: init at 1.0.3
Date: Thu, 12 Apr 2018 12:57:39 +0000
Message-ID: <38807.c380795694@nixpkgs.nixlore.dev>
In-Reply-To: <38807@nixpkgs.nixlore.dev>
References: <38807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38807#issuecomment-380795694
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to me that this isn't a library, i.e. it shouldn't be imported using `import macpack`. Therfore, it should use `buildPythonApplication` and be moved out of `pythonPackages`.
