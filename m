From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.snapcast: init at 2.0.9
Date: Mon, 05 Nov 2018 09:38:51 +0000
Message-ID: <49591.c435811798@nixpkgs.nixlore.dev>
In-Reply-To: <49591@nixpkgs.nixlore.dev>
References: <49591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49591#issuecomment-435811798
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do this by `disabled = !isPy3k` for python packages :)
