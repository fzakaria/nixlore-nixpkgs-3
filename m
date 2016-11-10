From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cjdns: Improving systemd unit description
Date: Thu, 10 Nov 2016 08:52:50 +0000
Message-ID: <20177.c259634543@nixpkgs.nixlore.dev>
In-Reply-To: <20177@nixpkgs.nixlore.dev>
References: <20177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20177#issuecomment-259634543
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use cjdns so I cannot say anything about the issues @spacekitteh experienced.
At least the upstream service file does not require network-online, and I don't understand why this is needed here.

I don't know why ordering after network-online does not work, that may be a bug in the networking module. Of course I'd favor fixing the real issue and not working around it in clients with unlimited restarts, but that's just my opinion.
If it was broken before and works like this, it's clearly an improvement..
