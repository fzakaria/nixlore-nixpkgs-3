From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.asciimatics: init at 1.10.0
Date: Wed, 23 Jan 2019 02:54:58 +0000
Message-ID: <54404.c456649809@nixpkgs.nixlore.dev>
In-Reply-To: <54404@nixpkgs.nixlore.dev>
References: <54404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54404#issuecomment-456649809
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need a pty allocator/terminal emulator to run the asciimatics tests in an unattended manner. I want to try using expect first, but I'm not sure if it will work properly when it comes to curses test. @cleverca22  suggested libtsm as it actually simulates a full terminal, but hardly any documentation.
