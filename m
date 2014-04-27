From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl should try a different mirror if the original returned unexpected contents
Date: Sun, 27 Apr 2014 18:52:54 +0000
Message-ID: <2284.c41505290@nixpkgs.nixlore.dev>
In-Reply-To: <2284@nixpkgs.nixlore.dev>
References: <2284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2284#issuecomment-41505290
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah, just thought of this...
while I would still advise against it, re-running curl with a `-4` option on retry would have the same effect as adding wget.
