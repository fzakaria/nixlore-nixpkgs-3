From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] pythonPackages.bcc-python: init at 0.5
Date: Tue, 29 May 2018 20:11:31 +0000
Message-ID: <41196.c392927410@nixpkgs.nixlore.dev>
In-Reply-To: <41196@nixpkgs.nixlore.dev>
References: <41196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41196#issuecomment-392927410
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is, I thought you were referring to having to use `buildPythonPackage`.

But, the actual issue is, as you pointed out, that it is made for a certain kernel version. Is it a problem that users of the Python library would have to use `override` in order to pass in a different kernel? There is no way around that, really, anyway.
