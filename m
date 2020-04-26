From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/python: document builders using doInstallCheck and not doCheck
Date: Sun, 26 Apr 2020 13:37:11 +0000
Message-ID: <86051.c619550948@nixpkgs.nixlore.dev>
In-Reply-To: <86051@nixpkgs.nixlore.dev>
References: <86051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86051#issuecomment-619550948
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not correct. It says right there that it picks up `attrs.doCheck`. Let me guess, you used `.overrideAttrs`?
