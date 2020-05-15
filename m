From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxModules.fancyindex: 0.4.3 -> 0.4.4
Date: Fri, 15 May 2020 05:00:33 +0000
Message-ID: <87736.r412348094@nixpkgs.nixlore.dev>
In-Reply-To: <87736@nixpkgs.nixlore.dev>
References: <87736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87736#pullrequestreview-412348094
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

```
[nix-shell:/home/jon/.cache/nixpkgs-review/pr-87736-2]$ nix-build ./nixpkgs/ -A nginxModules.fancyindex
these derivations will be built:
  /nix/store/96c46r2ipzydqngm4ajhjkja7ix2licy-source.drv
building '/nix/store/96c46r2ipzydqngm4ajhjkja7ix2licy-source.drv'...

trying https://github.com/aperezdc/ngx-fancyindex/archive/v0.4.4.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   131  100   131    0     0    190      0 --:--:-- --:--:-- --:--:--   190
100 26292    0 26292    0     0  26213      0 --:--:--  0:00:01 --:--:-- 26213
unpacking source archive /build/v0.4.4.tar.gz
/nix/store/8yyvc6ph7hrn7zlqn7w6y54zy9xh5igp-source
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
