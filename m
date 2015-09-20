From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goobook: 1.6 -> 1.9
Date: Sun, 20 Sep 2015 13:48:10 +0000
Message-ID: <9618.c141786120@nixpkgs.nixlore.dev>
In-Reply-To: <9618@nixpkgs.nixlore.dev>
References: <9618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9618#issuecomment-141786120
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nox-review pr 9618
[...]
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download mesos-0.23.0.tar.gz from any mirror
builder for ‘/nix/store/n7915fshdj2a161qm0h7nscr6jfibdyv-mesos-0.23.0.tar.gz.drv’ failed with exit code 1
building path(s) ‘/nix/store/ia3dgbzx5sbh03xfnpmmd3qhd0vh7f3j-libsoup-2.50.0’
cannot build derivation ‘/nix/store/9clhi4s2jf7v2xvh6baxdgiidim2z9gx-mesos-0.23.0.drv’: 1 dependencies couldn't be built
```

http://www.apache.org/dist/mesos/ there is only mesos 0.24 available...
