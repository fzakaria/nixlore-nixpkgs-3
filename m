From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qpaeq: init at 13.0
Date: Sat, 18 Jan 2020 23:25:02 +0000
Message-ID: <76321.c575947672@nixpkgs.nixlore.dev>
In-Reply-To: <76321@nixpkgs.nixlore.dev>
References: <76321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76321#issuecomment-575947672
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 fails with

```
  0     0    0     0    0     0      0      0 --:--:--  0:00:31 --:--:--     0
curl: (28) Failed to connect to www.freedesktop.org port 443: Connection timed out
error: cannot download libinput-1.15.0.tar.xz from any mirror
```

looks like it's just a network error, should work after restart
