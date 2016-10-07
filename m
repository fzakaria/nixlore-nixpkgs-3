From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: add configDir option
Date: Fri, 07 Oct 2016 13:03:57 +0000
Message-ID: <19289.c252246521@nixpkgs.nixlore.dev>
In-Reply-To: <19289@nixpkgs.nixlore.dev>
References: <19289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19289#issuecomment-252246521
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try something like

```
$ git rebase -i upstream/master
```

You should end up with a single commit. Then do

```
$ git push --force myfork openldap-add-configDir-option
```

to update the pull request.
