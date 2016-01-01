From: "fkz" <fkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanager tries to execute /sbin/modprobe
Date: Fri, 01 Jan 2016 23:12:32 +0000
Message-ID: <12063.c168349683@nixpkgs.nixlore.dev>
In-Reply-To: <12063@nixpkgs.nixlore.dev>
References: <12063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12063#issuecomment-168349683
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that's also possible, I don't know.
I'm wondering if I should file a bug against networkmanager and what to ask them for. Make the path compile-time configurable (then we still woudn't be able to use $PATH)? Using $PATH always? Make it configurable to use $PATH?
Maybe we should just patch it for now.
