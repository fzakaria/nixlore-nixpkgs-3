From: "retrry" <retrry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vagrant is broken
Date: Thu, 27 Aug 2015 11:32:52 +0000
Message-ID: <9474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9474
X-GitHub-Login: retrry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vagrant is broken after @domenkozar commit (https://github.com/NixOS/nixpkgs/commit/c00405d8d9bab331055f202f61ac117900454f36). It gives me error:

```
$ vagrant up
Vagrant failed to initialize at a very early stage:

The plugins failed to load properly. The error message given is
shown below.

The RubyEncoder loader is not installed. Please visit the http://www.rubyencoder.com/loaders/ RubyEncoder site to download the required loader for 'linux' and unpack it into '/nix/store/asyjm90wjia9vzp4y9f7i96lbzj0cz68-vagrant-1.7.4/opt/vagrant/embedded/rgloader' directory to run this protected script.
```

I tested Vagrant with that commit reverted and it works.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9474
