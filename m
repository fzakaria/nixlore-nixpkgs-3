From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sendgrid-python: init at 6.1.1
Date: Mon, 03 Aug 2020 20:34:00 +0000
Message-ID: <78649.r460319528@nixpkgs.nixlore.dev>
In-Reply-To: <78649@nixpkgs.nixlore.dev>
References: <78649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78649#pullrequestreview-460319528
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To comply with [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes) please have the commit message name be of the format
```
<pkg-name>: <subject-line>
```
for more examples, please look at https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes

in your case, the commit messages should be:
```
maintainers: add <name>
pythonPackages.python-http-client: init at <version>
pythonPackages.sendgrid: init at <version>
```
If you're unfamiliar editing git history, I would recommend looking into `git rebase --interactive` and `git add --patch`
