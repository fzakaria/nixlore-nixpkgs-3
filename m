From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.pygraphviz is broken
Date: Wed, 21 Jun 2017 18:31:32 +0000
Message-ID: <26738.c310166435@nixpkgs.nixlore.dev>
In-Reply-To: <26738@nixpkgs.nixlore.dev>
References: <26738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26738#issuecomment-310166435
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests of the package are failing causing the build to fail:
```python
'strict graph "" {...}\n' != 'strict graph {...}\n'
```
https://github.com/pygraphviz/pygraphviz/pull/129 makes me think they could be ignored, for know at least. If you agree I will go on and disable the check.
