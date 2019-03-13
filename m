From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] solaar: 2018-02-02 -> 2019-01-30 + udev rules inclusion
Date: Wed, 13 Mar 2019 17:09:30 +0000
Message-ID: <57592.c472517217@nixpkgs.nixlore.dev>
In-Reply-To: <57592@nixpkgs.nixlore.dev>
References: <57592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57592#issuecomment-472517217
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also took the opportunity to cleanup using pname/version and removing a now unused attribute.

From nixpkgs manual:

>  namePrefix: Prepends text to ${name} parameter. In case of libraries, this defaults to "python3.5-" for Python 3.5, etc., and in case of applications to "".
