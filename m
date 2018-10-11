From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JNI with jdk10 on macOS delegates to system installed jdk
Date: Thu, 11 Oct 2018 07:03:04 +0000
Message-ID: <48197.c428844041@nixpkgs.nixlore.dev>
In-Reply-To: <48197@nixpkgs.nixlore.dev>
References: <48197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48197#issuecomment-428844041
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also set the `PATH` to empty just to make sure it wasn't looking for the jdk by resolving `javac` or something.
