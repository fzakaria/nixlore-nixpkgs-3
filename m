From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openzwave & pythonPackages.python_openzwave: init at 20180404 and 0.4.4
Date: Sun, 08 Apr 2018 11:23:33 +0000
Message-ID: <38577.c379542521@nixpkgs.nixlore.dev>
In-Reply-To: <38577@nixpkgs.nixlore.dev>
References: <38577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38577#issuecomment-379542521
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@etu I investigated why `extraComponents = [ "zwave" ];` fails for you. Can you try again with the commit I pushed?
