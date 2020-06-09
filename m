From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liberfa: init at 1.7.0
Date: Tue, 09 Jun 2020 22:22:07 +0000
Message-ID: <79842.c641612442@nixpkgs.nixlore.dev>
In-Reply-To: <79842@nixpkgs.nixlore.dev>
References: <79842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79842#issuecomment-641612442
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff looks good (though it may be a good idea to keep the `fullName` in the license spec). Please squash your commits into two:

```
maintains: add mir06
liberfa: init at 1.7.0
```

In case you're not familiar with the workflow, see Situation 3 in https://about.gitlab.com/blog/2018/06/07/keeping-git-commit-history-clean/.
