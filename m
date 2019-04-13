From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add `tmpOnTmpfs` feature from #23912
Date: Sat, 13 Apr 2019 22:44:07 +0000
Message-ID: <27189.c482895682@nixpkgs.nixlore.dev>
In-Reply-To: <27189@nixpkgs.nixlore.dev>
References: <27189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27189#issuecomment-482895682
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should converting `systemd.mounts` to an attrset be part of the effort? I cannot think of a way to do this in a backwards compatible way.
