From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] New package: frescobaldi
Date: Sun, 26 Oct 2014 19:41:01 +0000
Message-ID: <4653.c60529262@nixpkgs.nixlore.dev>
In-Reply-To: <4653@nixpkgs.nixlore.dev>
References: <4653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4653#issuecomment-60529262
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sepi yes, you can disable building it on py3 with `disabled`, look in python-packages.nix for some examples. Unless you want to fix for py3, but that's not a requirement of course.
