From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Heroku toolbelt core plugins don't work
Date: Sat, 10 Oct 2015 00:17:10 +0000
Message-ID: <10298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10298
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `heroku-3.32.0` installed on NixOS 15.09, none of the core plugins (beside `heroku-apps`) appear to work:

```
$ nixos-version
15.09.587.dbf2827 (Dingo)

$ heroku fork --help
Installing core plugins heroku-cli-addons, heroku-apps, heroku-fork, heroku-git, heroku-local, heroku-run, heroku-status...
 ▸    
 !    fork is not a heroku command. See `heroku help`.
```

I think this might be a regression, because I don't remember seeing `Installing core plugins heroku-cli-addons, heroku-apps, heroku-fork, heroku-git, heroku-local, heroku-run, heroku-status...` on every invocation of the `heroku` command before nixos-15.09.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10298
