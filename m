From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.labelbox: init at 2.1
Date: Wed, 11 Sep 2019 12:26:39 +0000
Message-ID: <68097.c530357232@nixpkgs.nixlore.dev>
In-Reply-To: <68097@nixpkgs.nixlore.dev>
References: <68097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68097#issuecomment-530357232
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you can use the master branch with a fixed commit.

Permission related error is still there on my system. 

`  File "/nix/store/m7kvd3qg2dwl6kzp583f6bdc16d2hpps-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/utils.py", line 869, in mkdir_p
    os.mkdir(newdir)
PermissionError: [Errno 13] Permission denied: '/homeless-shelter'
builder for '/nix/store/hcgf2bi6pyaj3giz9isxwjnin003agbf-labelbox-python-0.0.2.drv' failed with exit code 1
`
