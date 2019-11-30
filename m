From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jimtcl: 0.78 -> 0.79
Date: Sat, 30 Nov 2019 23:01:22 +0000
Message-ID: <74408.c560028181@nixpkgs.nixlore.dev>
In-Reply-To: <74408@nixpkgs.nixlore.dev>
References: <74408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74408#issuecomment-560028181
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding closure size -> `nix path-info -sSh`

```console
# shared:
/nix/store/h1fp8p8iismn0fs7gs1s4hzrcgdwhdxp-jimtcl-0.79  816.7K   74.4M

# static:
/nix/store/0g656h5i04kg0rlz8vj8111l8qj991ix-jimtcl-0.79    1.3M   75.0M
```
