From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gd: cherry-pick a temporary patch for darwin
Date: Tue, 19 Jul 2016 06:46:46 +0000
Message-ID: <17083.c233546131@nixpkgs.nixlore.dev>
In-Reply-To: <17083@nixpkgs.nixlore.dev>
References: <17083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17083#issuecomment-233546131
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This only produces the `dev` output, both `out` and `bin` are missing.

I also ran into this, but `nix-prefetch-url` reports the expected sha. I'm not sure what could have caused that.

```
trying https://github.com/libgd/libgd/commit/502e4cd873c3b37b307b9f450ef827d40916c3d6.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1593    0  1593    0     0   1864      0 --:--:-- --:--:-- --:--:--  3739
output path ‘/nix/store/4pahqchza2xzhjdcgbqxfq4fcgm8p656-502e4cd873c3b37b307b9f450ef827d40916c3d6.patch’ has sha256 hash ‘0gawr2c4zr6cljnwzhdlxhz2mkbg0r5vzvr79dv6yf6fcj06awfs’ when ‘1nln93l1fjwsql419jkfbb66p29lm9d3f0vmcj968r7rnxcwvzil’ was expected
```
