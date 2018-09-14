From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: 2.121.2 -> 2.138.1
Date: Fri, 14 Sep 2018 13:03:19 +0000
Message-ID: <46642.c421351573@nixpkgs.nixlore.dev>
In-Reply-To: <46642@nixpkgs.nixlore.dev>
References: <46642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46642#issuecomment-421351573
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46642&attempt_id=21918459-dac4-4e53-8ccd-f8daceead1fe)

Attempted: jenkins

Partial log (click to expand)
```
copying path '/nix/store/sp9y40cncwvs6zip70wij05lin95c931-curl-7.61.0-dev' from 'https://nix-cache.s3.amazonaws.com'...
building '/nix/store/s1vmd50a2h5b814vsgpjxxk98rajir6p-jenkins.war.drv'...

trying http://mirrors.jenkins.io/war-stable/2.138.1/jenkins.war
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   249  100   249    0     0    459      0 --:--:-- --:--:-- --:--:--   459
100 72.2M  100 72.2M    0     0  22.2M      0  0:00:03  0:00:03 --:--:-- 27.9M
building '/nix/store/c7lqirb7dpkspakwn2sdcfinqm00p1ak-jenkins-2.138.1.drv'...
/nix/store/rf4d72yznn3ifgnhvi00f69cqmhdr7jp-jenkins-2.138.1
```
