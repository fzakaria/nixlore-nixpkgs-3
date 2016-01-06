From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python buildout is broken after change to use wheels internally
Date: Wed, 06 Jan 2016 20:02:53 +0000
Message-ID: <12141.c169442157@nixpkgs.nixlore.dev>
In-Reply-To: <12141@nixpkgs.nixlore.dev>
References: <12141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12141#issuecomment-169442157
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In short, I'm interested, which code removes namespace markers and why. Probably for a good reason, but I'd like to know. Some setuptools command seems to have code for clearing them ("install_lib"), but haven't managed to test yet if it's it.
