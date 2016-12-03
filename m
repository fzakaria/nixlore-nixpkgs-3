From: "proteansec" <proteansec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: kubernetes update package and module
Date: Sat, 03 Dec 2016 10:27:57 +0000
Message-ID: <19023.c264630939@nixpkgs.nixlore.dev>
In-Reply-To: <19023@nixpkgs.nixlore.dev>
References: <19023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19023#issuecomment-264630939
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, solved with the following commands; note that the second command is necessary, otherwise the rm will still throw an error about not being able to remove a file, since non exists. Thanks

```
# mkdir -p /opt/cni/bin
# touch /opt/cni/bin/temp
```
