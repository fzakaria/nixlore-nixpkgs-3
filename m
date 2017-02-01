From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroku: 3.43.12 -> 3.43.16
Date: Wed, 01 Feb 2017 10:56:26 +0000
Message-ID: <22341.c276628911@nixpkgs.nixlore.dev>
In-Reply-To: <22341@nixpkgs.nixlore.dev>
References: <22341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22341#issuecomment-276628911
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `ruby` to `binPath` helps, but now:
```
rasen@Larry ~/nixpkgs> ./result/bin/heroku 
 ▸    dashboard is not a heroku command.
 ▸    Perhaps you meant whoami?
 ▸    Run heroku _ to run heroku whoami.
 ▸    Run heroku help for a list of available commands.
```

(though, all other commands work fine.)
