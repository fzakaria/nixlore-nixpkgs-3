From: "seschwar" <seschwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: playonlinux can't find libgobject
Date: Sun, 22 May 2016 21:36:11 +0000
Message-ID: <14914.c220857942@nixpkgs.nixlore.dev>
In-Reply-To: <14914@nixpkgs.nixlore.dev>
References: <14914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14914#issuecomment-220857942
X-GitHub-Login: seschwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround would be building playonlinux against wxPython30. This produces a working package. However wxPython28 remains broken.
