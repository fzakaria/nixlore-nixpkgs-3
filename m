From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pwsafe stopped working
Date: Fri, 13 Apr 2018 13:57:14 +0000
Message-ID: <38727.c381143637@nixpkgs.nixlore.dev>
In-Reply-To: <38727@nixpkgs.nixlore.dev>
References: <38727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38727#issuecomment-381143637
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `configuration.nix`, in user section, like this: https://github.com/mrkkrp/nix-workstation/blob/master/configuration.nix#L167.

```
$ ls -l $(which pwsafe)
lrwxrwxrwx 2 root root 66 Jan  1  1970 /etc/profiles/per-user/mark/bin/pwsafe -> /nix/store/07ymrg9yqx5dv927pjsqqlln3jfvldhv-pwsafe-0.99/bin/pwsafe

```
