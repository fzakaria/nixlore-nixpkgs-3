From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium is not adequately sandboxed on Linux 3.4
Date: Sun, 01 Sep 2013 11:50:32 +0000
Message-ID: <895.c23623437@nixpkgs.nixlore.dev>
In-Reply-To: <895@nixpkgs.nixlore.dev>
References: <895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/895#issuecomment-23623437
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just `libexec/chromium/chromium_sandbox` needs to have the setuid bit, which is a tiny binary.  All the distributions setuid it, afaik.  I'd be surprised if Google screwed it up.
