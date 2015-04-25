From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: enable service/config reload
Date: Sat, 25 Apr 2015 19:21:59 +0000
Message-ID: <7555.c96266170@nixpkgs.nixlore.dev>
In-Reply-To: <7555@nixpkgs.nixlore.dev>
References: <7555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7555#issuecomment-96266170
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So you mkForce serviceConfig.ExecStart and pass in /etc/myconfig or something? So that nixos won't automatically restart your service?
