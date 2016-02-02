From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 0.23.0 -> 0.26.0
Date: Tue, 02 Feb 2016 13:14:58 +0000
Message-ID: <12572.c178570643@nixpkgs.nixlore.dev>
In-Reply-To: <12572@nixpkgs.nixlore.dev>
References: <12572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12572#issuecomment-178570643
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that this line tries to do it:

```
export MAVEN_OPTS="-Dmaven.repo.local=${mavenRepo}"
```

but it looks like it doesn't work for Travis.
I find something similar https://github.com/travis-ci/travis-ci/issues/4613
