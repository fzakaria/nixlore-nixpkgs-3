From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: enable pulseaudio by default
Date: Fri, 16 Feb 2018 07:35:39 +0000
Message-ID: <35005.c366163635@nixpkgs.nixlore.dev>
In-Reply-To: <35005@nixpkgs.nixlore.dev>
References: <35005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35005#issuecomment-366163635
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35005&attempt_id=18a6b716-634f-49b4-8dae-ed63a9417448)

Partial log (click to expand)
```
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  8 37.0M    8 3162k    0     0  3188k      0  0:00:11 --:--:--  0:00:11 3185k
 78 6781k   78 5300k    0     0  5359k      0  0:00:01 --:--:--  0:00:01 5354k
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 6781k  100 6781k    0     0  5902k      0  0:00:01  0:00:01 --:--:-- 5902k


 84  879k   84  747k    0     0   674k      0  0:00:01  0:00:01 --:--:--  674k
 40 37.0M   40 15.1M    0     0  7522k      0  0:00:05  0:00:02  0:00:03 7522k
100  879k  100  879k    0     0   733k      0  0:00:01  0:00:01 --:--:--  732k


 78 37.0M   78 28.9M    0     0  9588k      0  0:00:03  0:00:03 --:--:-- 9588k
100 37.0M  100 37.0M    0     0   9.7M      0  0:00:03  0:00:03 --:--:--  9.7M

building path(s) ‘/nix/store/jk52gpjm3pnji51x7nzvs555h4c8qwc0-firefox-58.0.2’
/nix/store/jk52gpjm3pnji51x7nzvs555h4c8qwc0-firefox-58.0.2
```
