From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `command not found: rsync` when using rsync with external host
Date: Thu, 12 Mar 2020 21:31:15 +0000
Message-ID: <82439.c598427195@nixpkgs.nixlore.dev>
In-Reply-To: <82439@nixpkgs.nixlore.dev>
References: <82439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82439#issuecomment-598427195
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try running with strace, that might point you to what exactly is missing. Does the remote host have rsync installed?
