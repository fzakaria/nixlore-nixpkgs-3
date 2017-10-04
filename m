From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonfire: init at 0.0.7
Date: Wed, 04 Oct 2017 09:55:26 +0000
Message-ID: <29813.c334106815@nixpkgs.nixlore.dev>
In-Reply-To: <29813@nixpkgs.nixlore.dev>
References: <29813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29813#issuecomment-334106815
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej just rebased the changes to remove extraneous files.

I also tried updating the version to `2017-01-19` and `unstable-2017-01-19` but pip fails with these.

```
/nix/store/9b4d3vb92z7b4ydxdk1zg9slvcfdgaxm-python3.6-bootstrapped-pip-9.0.1/lib/python3.6/site-packages/setuptools/dist.py:360: UserWarning: The version specified ('unstable-2017-01-19') is an invalid version, this may not work as expected with newer versions of setuptools, pip, and PyPI. Please see PEP 440 for more details.
  "details." % self.metadata.version
```
