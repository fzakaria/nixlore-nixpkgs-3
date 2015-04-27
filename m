From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Curl fails with "curl: (7) Failed to connect to ... port 80: Connection refused"
Date: Mon, 27 Apr 2015 09:39:28 +0000
Message-ID: <7586.c96584904@nixpkgs.nixlore.dev>
In-Reply-To: <7586@nixpkgs.nixlore.dev>
References: <7586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7586#issuecomment-96584904
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My first guess would be, that this is a user-agent issue. Try downloading it with the option `--user-agent 'Mozilla/5.0'`. However, I am not able to reproduce your problem.

```
% curl -O http://www.linuxfromscratch.org/patches/blfs/svn/pycairo-1.10.0-waf_unpack-1.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   597  100   597    0     0   1613      0 --:--:-- --:--:-- --:--:--  1617
```
