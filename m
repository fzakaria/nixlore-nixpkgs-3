From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptpython: init at 0.35
Date: Wed, 05 Oct 2016 20:37:35 +0000
Message-ID: <19272.c251792230@nixpkgs.nixlore.dev>
In-Reply-To: <19272@nixpkgs.nixlore.dev>
References: <19272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19272#issuecomment-251792230
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin do you have sandbox build enabled? 

```
reading manifest file 'ptpython.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
/nix/store/m7acq7f723npd8plkkb34wwlfdcix9mr-python3-3.5.2/lib/python3.5/distutils/dist.py:261: UserWarning: Unknown distribution option: 'extra_require'
  warnings.warn(msg)
no previously-included directories found matching 'examples/sample?/build'
writing manifest file 'ptpython.egg-info/SOURCES.txt'
running build_ext
error: [Errno 2] No such file or directory: '/homeless-shelter/.ptpython/'
```
