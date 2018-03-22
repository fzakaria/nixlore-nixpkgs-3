From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.face_recognition: init at 1.2.1
Date: Thu, 22 Mar 2018 23:03:47 +0000
Message-ID: <37566.c375485754@nixpkgs.nixlore.dev>
In-Reply-To: <37566@nixpkgs.nixlore.dev>
References: <37566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37566#issuecomment-375485754
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> when using Python 2. There was no problem with Python 3. Did you test both versions?

Yes I did (see the results of the REPL session I copied into the commit message). I actually use this library on a simple test project with Python 2.7 and the current derivation lives in my local Nix store (built with sandbox enabled).
Can you give me a precise guidance to reproduce this issue?

> Did you open an issue?

https://github.com/ageitgey/face_recognition/issues/417
