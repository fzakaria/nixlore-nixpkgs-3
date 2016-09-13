From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS sshd_config and/or PAM(?) breaks this config
Date: Tue, 13 Sep 2016 18:17:49 +0000
Message-ID: <18503.c246773791@nixpkgs.nixlore.dev>
In-Reply-To: <18503@nixpkgs.nixlore.dev>
References: <18503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18503#issuecomment-246773791
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know the Match directive works, because without it I'm not allowed to type my password (as expected):

```
$ ssh -o PreferredAuthentications=password -o PubkeyAuthentication=no $server
Permission denied (publickey,keyboard-interactive).
```
