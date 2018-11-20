From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyupdate: init at 0.2.16
Date: Tue, 20 Nov 2018 10:35:01 +0000
Message-ID: <50817.r176698550@nixpkgs.nixlore.dev>
In-Reply-To: <50817@nixpkgs.nixlore.dev>
References: <50817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50817#pullrequestreview-176698550
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Judging by setup.py, this needs a disabled = !isPy3k.
