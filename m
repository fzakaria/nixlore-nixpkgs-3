From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openvpn service waits a long time and fails
Date: Tue, 05 May 2015 14:18:35 +0000
Message-ID: <7703.c99092257@nixpkgs.nixlore.dev>
In-Reply-To: <7703@nixpkgs.nixlore.dev>
References: <7703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7703#issuecomment-99092257
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't know, I only have experience running it as a client. It's possible that the sd_notify call is not reached for the server case, so maybe another one needs to be added.
