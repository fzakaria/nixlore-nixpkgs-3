From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: pin voluptuous version
Date: Mon, 19 Feb 2018 12:50:52 +0000
Message-ID: <35174.c366684369@nixpkgs.nixlore.dev>
In-Reply-To: <35174@nixpkgs.nixlore.dev>
References: <35174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35174#issuecomment-366684369
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure is due to pytest-mock not building, which is fixed by https://github.com/NixOS/nixpkgs/pull/35170.
