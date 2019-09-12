From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.labelbox: init at 2.1
Date: Thu, 12 Sep 2019 12:29:21 +0000
Message-ID: <68097.c530802276@nixpkgs.nixlore.dev>
In-Reply-To: <68097@nixpkgs.nixlore.dev>
References: <68097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68097#issuecomment-530802276
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai @jonringer 
Finally i managed to build labelbox-python from master of 
https://github.com/Labelbox/labelbox-python

I had to disable `pytest` for now. I am getting this error when trying to run pytest, which i understand is **not passing correct arguments to pytest.**

`running install tests
ERROR: usage: pytest [options] [file_or_dir] [file_or_dir] [...]
pytest: error: unrecognized arguments: --cov-report --cov-report term --cov=labelbox
  inifile: /build/labelbox-python-f55ba70/setup.cfg
  rootdir: /build/labelbox-python-f55ba70
`
Some inputs are present at : https://github.com/Labelbox/labelbox-python/blob/master/setup.cfg#L62
