From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix failing NixOS tests
Date: Fri, 11 May 2018 17:55:18 +0000
Message-ID: <40257.c388438424@nixpkgs.nixlore.dev>
In-Reply-To: <40257@nixpkgs.nixlore.dev>
References: <40257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40257#issuecomment-388438424
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I am experimenting with QEMU settings to see if giving the VM its own (non-real-time) clock can avoid the "Timer got out of sync" errors for Home Assistant, but I think we can't fully get rid of them.
