From: "seagreen" <seagreen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo must be owned by uid 0 and have the setuid bit set
Date: Fri, 17 Mar 2017 16:32:26 +0000
Message-ID: <22914.c287404393@nixpkgs.nixlore.dev>
In-Reply-To: <22914@nixpkgs.nixlore.dev>
References: <22914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22914#issuecomment-287404393
X-GitHub-Login: seagreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ohhh, I tried `/run/setuid-wrappers` (from earlier in the thread), not `/var/setuid-wrappers`.
