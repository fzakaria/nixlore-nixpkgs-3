From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glusterfs: add service
Date: Fri, 03 Feb 2017 14:51:55 +0000
Message-ID: <22225.c277266069@nixpkgs.nixlore.dev>
In-Reply-To: <22225@nixpkgs.nixlore.dev>
References: <22225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22225#issuecomment-277266069
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking more into glusterfs, I get the impression that you wouldn't ordinarily deploy it on a desktop or anywhere with direct access to the external network, so it's not that much of a concern that it runs unconstrained.
