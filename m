From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools: /etc/os-release is too large
Date: Tue, 18 Sep 2018 10:21:03 +0000
Message-ID: <46527.c422338554@nixpkgs.nixlore.dev>
In-Reply-To: <46527@nixpkgs.nixlore.dev>
References: <46527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46527#issuecomment-422338554
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lsb-release just ignore this file:

```
bash -x /nix/store/hyamhlwflc6i072s4fzwws6lk6ikb3im-lsb-release-1.4/bin/.lsb_release-wrapped
+ SCRIPTVERSION=1.4
+ INFO_ROOT=/etc
+ INFO_LSB_FILE=lsb-release
+ INFO_DISTRIB_SUFFIX=release
+ ALTERNATE_DISTRIB_FILE=/etc/debian_version
+ ALTERNATE_DISTRIB_NAME=Debian
+ CHECKFIRST=/etc/redhat-release
+ EXIT_STATUS=0
+ ERROR_UNKNOWN=10
+ ERROR_USER=1
+ ERROR_PROGRAM=2
+ ERROR_NOANSWER=3
+ MSG_LSBVER='LSB Version:\t'
+ MSG_DISTID='Distributor ID:\t'
+ MSG_DISTDESC='Description:\t'
+ MSG_DISTREL='Release:\t'
+ MSG_DISTCODE='Codename:\t'
+ MSG_NA=n/a
+ MSG_NONE='(none)'
+ MSG_RESULT=
+ DESCSTR_DELI=release
+ '[' -z '' ']'
+ ARG_V=y
+ '[' -n '' ']'
+ GetLSBInfo
+ '[' -f /etc/lsb-release ']'
+ '[' -z '' ']'
+ LSB_VERSION=n/a
+ GetDistribInfo
+ NO=
+ '[' -n '' ']'
+ '[' -z '' ']'
+ '[' -n '' ']'
+ '[' -z '' ']'
+ '[' -n '' ']'
+ '[' -z '' ']'
+ '[' -n '' ']'
+ '[' -n '' ']'
+ '[' -n y ']'
+ DisplayVersion
+ '[' -z '' ']'
+ echo -e 'LSB Version:\tn/a'
LSB Version:    n/a
+ '[' -n '' ']'
+ '[' -n '' ']'
+ '[' -n '' ']'
+ '[' -n '' ']'
+ '[' -n '' ']'
+ exit 0
```
