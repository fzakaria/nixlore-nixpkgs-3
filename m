From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Supplementary derivation for s3cmd, building from git HEAD.
Date: Mon, 02 Jun 2014 14:40:31 +0000
Message-ID: <2809.c44845130@nixpkgs.nixlore.dev>
In-Reply-To: <2809@nixpkgs.nixlore.dev>
References: <2809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2809#issuecomment-44845130
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ $(nix-build -A s3cmd_15_pre_81e3842f7a --no-out-link)/bin/s3cmd --help

!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
ImportError trying to import dateutil.parser.
Please install the python dateutil module:
$ sudo apt-get install python-dateutil
  or
$ sudo yum install python-dateutil
  or
$ pip install python-dateutil
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
Traceback (most recent call last):
  File "/nix/store/q5h7b7id0kvssj69hlsanm6v802x3pfi-python2.7-s3cmd-1.5-pre-81e3842f7a/bin/.s3cmd-wrapped", line 2502, in <module>
    except (ParameterError, InvalidFileError), e:
NameError: name 'ParameterError' is not defined
```
