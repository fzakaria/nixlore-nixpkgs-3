From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: bluetooth support is missing
Date: Wed, 18 Feb 2015 11:05:43 +0000
Message-ID: <6414.c74847202@nixpkgs.nixlore.dev>
In-Reply-To: <6414@nixpkgs.nixlore.dev>
References: <6414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6414#issuecomment-74847202
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python needs to be compiled with bluez headers, but bluez depends on python. The effort is to refactor bluez to optionally support python, bootstrap python with it and then build bluez with python support.

This is needed for all python interpreters.
