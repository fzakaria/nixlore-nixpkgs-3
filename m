From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPythonPackage uses postFixup for itself
Date: Sat, 23 Jul 2016 22:10:34 +0000
Message-ID: <9204.c234743392@nixpkgs.nixlore.dev>
In-Reply-To: <9204@nixpkgs.nixlore.dev>
References: <9204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9204#issuecomment-234743392
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope. buildPythonPackage still wraps programs in postFixup.
