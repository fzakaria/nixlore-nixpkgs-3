From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rabbit MQ management UI is not accessing when running with nixos 17.09 + docker 17.09
Date: Wed, 18 Oct 2017 14:22:34 +0000
Message-ID: <30289.c337607953@nixpkgs.nixlore.dev>
In-Reply-To: <30289@nixpkgs.nixlore.dev>
References: <30289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30289#issuecomment-337607953
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Took latest `ubuntu 17.04`, installed latest `docker ce 17.09`. Tried same scenario:

1. init single noded swarm node
2. create overlay network
3. start a rabbitmq service on that network exposing `15672` port
4. open browser and navigate to `http://127.0.0.1:15672`

All works! I think there is something in NixOS in the end of the day :(
