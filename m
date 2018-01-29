From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyhomematic: init at 0.1.38
Date: Mon, 29 Jan 2018 14:55:26 +0000
Message-ID: <33862.c361270233@nixpkgs.nixlore.dev>
In-Reply-To: <33862@nixpkgs.nixlore.dev>
References: <33862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33862#issuecomment-361270233
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disbled tests because they require network access and a Homematic device called CCU:
https://github.com/danielperna84/pyhomematic/blob/0.1.38/test.py
