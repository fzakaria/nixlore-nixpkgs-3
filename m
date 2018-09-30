From: "stevesoltys" <stevesoltys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: container DNS config broken on update
Date: Sun, 30 Sep 2018 16:51:59 +0000
Message-ID: <45450.c425734560@nixpkgs.nixlore.dev>
In-Reply-To: <45450@nixpkgs.nixlore.dev>
References: <45450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45450#issuecomment-425734560
X-GitHub-Login: stevesoltys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andrewchambers 

I resolved this by enabling `networking.useHostResolvConf` inside the container. Not sure if you already have that enabled?
