From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iodine service: add client mode implimentation
Date: Sat, 26 Mar 2016 16:32:04 +0000
Message-ID: <14222.c201885017@nixpkgs.nixlore.dev>
In-Reply-To: <14222@nixpkgs.nixlore.dev>
References: <14222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14222#issuecomment-201885017
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Superficially, this looks okay to me, but I know nothing about the service nor do I intend to use it.

On a related note: I find the interface somewhat ugly; changing from server to client with a single switch is odd to me, I'd prefer to have `services.iodined-client` and `services.iodined-server` as separate namespaces. Thoughts? (I think we can still merge this in the interim, though, if it works for you).
