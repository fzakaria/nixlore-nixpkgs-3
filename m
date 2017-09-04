From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tigervnc references /usr/bin/ssh for launching tunnel
Date: Mon, 04 Sep 2017 23:23:44 +0000
Message-ID: <29003.c327038507@nixpkgs.nixlore.dev>
In-Reply-To: <29003@nixpkgs.nixlore.dev>
References: <29003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29003#issuecomment-327038507
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does adding either `-SSHClient /run/current-system/sw/bin/ssh` or `-extSSHClient /run/current-system/sw/bin/ssh` to the command work?
