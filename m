From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: 2.121.2 -> 2.138.1
Date: Fri, 14 Sep 2018 13:03:29 +0000
Message-ID: <46642.c421351614@nixpkgs.nixlore.dev>
In-Reply-To: <46642@nixpkgs.nixlore.dev>
References: <46642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46642#issuecomment-421351614
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46642&attempt_id=69f62366-936e-4d5a-94b9-958be7e543b2)

Attempted: jenkins

Partial log (click to expand)
```
copying path '/nix/store/33lrz8ysqmj40x48gd2yj10xra9jxh6i-curl-7.61.0-dev' from 'https://cache.nixos.org'...
building '/nix/store/xxn08yywyl23ix8ql505kh3zncva45iq-jenkins.war.drv'...

trying http://mirrors.jenkins.io/war-stable/2.138.1/jenkins.war
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   252  100   252    0     0    686      0 --:--:-- --:--:-- --:--:--   684
100 72.2M  100 72.2M    0     0  14.4M      0  0:00:04  0:00:04 --:--:-- 19.5M
building '/nix/store/yyfs8q1ji816yra8janxrq3ywsq8810a-jenkins-2.138.1.drv'...
/nix/store/09mdvabqhn0xpapbxfrsl0p7zic0iwn8-jenkins-2.138.1
```
