From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synapse: init at 0.2.99.1
Date: Sat, 25 Jul 2015 10:57:38 +0000
Message-ID: <8878.c124833749@nixpkgs.nixlore.dev>
In-Reply-To: <8878@nixpkgs.nixlore.dev>
References: <8878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8878#issuecomment-124833749
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you're don with clean-ups, please squash all commits into one ("synapse: init at ..."):

```
git pull
git rebase -i origin/master (and do the squashing)
git push --force
```
