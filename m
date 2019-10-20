From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zabbix: init at 4.4.0
Date: Sun, 20 Oct 2019 17:25:01 +0000
Message-ID: <71450.r304268814@nixpkgs.nixlore.dev>
In-Reply-To: <71450@nixpkgs.nixlore.dev>
References: <71450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71450#pullrequestreview-304268814
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds fine on NixOS, not sure how to test:

```
[10:24:34] jon@jon-desktop /home/jon/projects/nixpkgs ((fdee83d0fb4...))
$ nix-build -A zabbix44
...
/nix/store/rl48np16cqzw0m1hj6snxqnrjqbbf6il-zabbix-agent-4.4.0
/nix/store/bks45cjcfkg0kkgkqfx64r0l979bd7js-zabbix-proxy-4.4.0
/nix/store/1hcwdpnls85v8z0nv952pnjsawk5mnpg-zabbix-proxy-4.4.0
/nix/store/7bizisz86ywv7821zhh2i7gll1r2v20r-zabbix-proxy-4.4.0
/nix/store/var0kaz7i5fs5maychlrph292bgkyr7s-zabbix-server-4.4.0
/nix/store/cam4dbag48ay93inwgq9zhwsiwcf4nnz-zabbix-server-4.4.0
/nix/store/crrq6awjn09skmqf8084px9bwwhapvz8-zabbix-web-4.4.0
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
