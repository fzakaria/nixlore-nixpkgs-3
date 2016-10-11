From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add cleantmp service
Date: Tue, 11 Oct 2016 21:24:26 +0000
Message-ID: <19463.c253051128@nixpkgs.nixlore.dev>
In-Reply-To: <19463@nixpkgs.nixlore.dev>
References: <19463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19463#issuecomment-253051128
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh weird, for some reason I noticed my tmpfiles weren't being cleaned. I guess systemd-tmpfiles has a long default time?
