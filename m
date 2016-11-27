From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setup of Rmilter and Rspamd for spam filtering?
Date: Sun, 27 Nov 2016 12:35:46 +0000
Message-ID: <20715.c263119903@nixpkgs.nixlore.dev>
In-Reply-To: <20715@nixpkgs.nixlore.dev>
References: <20715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20715#issuecomment-263119903
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rmilter seems to open a unix socket at `/run/rmilter/rmilter.sock`, there is also an option to listen on tcp, but is not enabled by default: `services.rmilter.bindInetSockets`. Rmilter also seems to be configured to use Rspamd if both are enabled.
