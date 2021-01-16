From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: angr
Date: Sat, 16 Jan 2021 17:16:03 +0000
Message-ID: <67413.c761599849@nixpkgs.nixlore.dev>
In-Reply-To: <67413@nixpkgs.nixlore.dev>
References: <67413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67413#issuecomment-761599849
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as long as the package additions don't look like massive maintenance burdens and the upstreams are semi-active, I don't mind bringing in what else is needed.

Originally, I just had issues with `cooldict`, and you can see from the commit history https://github.com/zardus/cooldict/commits/master that it's not super active, and has a few other red flags (no releases, commit history is... weird, profanity for the purpose of being "edgy"). But it was removed as a dependency, so that's no longer an issue.
