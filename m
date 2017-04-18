From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: znapzend service: reload is broken
Date: Tue, 18 Apr 2017 22:08:52 +0000
Message-ID: <24438.c294998633@nixpkgs.nixlore.dev>
In-Reply-To: <24438@nixpkgs.nixlore.dev>
References: <24438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24438#issuecomment-294998633
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, looks like you're experiencing the same problem. When you activate the new configuration the service is started and then reloaded, killing it.
