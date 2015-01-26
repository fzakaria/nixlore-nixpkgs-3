From: "dcapwell" <dcapwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [groovy 2.3.9] cannot build, bad sha256 hash
Date: Mon, 26 Jan 2015 23:17:34 +0000
Message-ID: <5997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5997
X-GitHub-Login: dcapwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to install groovy I get the following

```
$ nix-env --install groovy
...
/nix/store/vid0qvzarq5frzwdqnjg4nhhkal4sqpn-curl-7.39.0/bin/curl-config: interpreter directive changed from " /bin/sh" to "/nix/store/8a0sc9nhmx273mmrf0pxs9jkbwac58qi-bash-4.3-p30/bin/sh  "
building path(s) ‘/nix/store/p85gzy67x98fnr1y2i9f22528izpjj0w-groovy-binary-2.3.9.zip’

trying http://dl.bintray.com/groovy/maven/groovy-binary-2.3.9.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 31.4M  100 31.4M    0     0  16.5M      0  0:00:01  0:00:01 --:--:-- 18.2M
output path ‘/nix/store/p85gzy67x98fnr1y2i9f22528izpjj0w-groovy-binary-2.3.9.zip’ should have sha256 hash ‘1lk942v7gd3ism4cw8gqk9ndr6yjwkgxc55z7p366khiv8d4f608’, instead has ‘069nsmas1bdzdcd06mz9zw1zrzmfdhpsr4l4y0v9ilw4pchd2h48’
cannot build derivation ‘/nix/store/px9a3s3y1l7f57lr6231vxxf8vq8v6nc-groovy-2.3.9.drv’: 1 dependencies couldn't be built
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5997
