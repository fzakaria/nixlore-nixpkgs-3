From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard: add generatePrivateKeyFile option + test
Date: Sun, 16 May 2021 13:40:49 +0000
Message-ID: <60138.c841818767@nixpkgs.nixlore.dev>
In-Reply-To: <60138@nixpkgs.nixlore.dev>
References: <60138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60138#issuecomment-841818767
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So basically, the `.path` unit in this case is a NO-OP.

@arianvp It also makes it impossible to stop the service, see #123203.
