From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: to-do list of potentially out-dated overrides
Date: Mon, 22 Jun 2020 19:04:30 +0000
Message-ID: <86500.c647716960@nixpkgs.nixlore.dev>
In-Reply-To: <86500@nixpkgs.nixlore.dev>
References: <86500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86500#issuecomment-647716960
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lot of linked reports and PRs are closed/merged, but Nixpkgs awaits on project release a package on Hackage.

So since those reports/PRs are solved:
  1. they should be deleted, so `krank` does not false-positive on them
  2. they should be deleted/replaced to not misled contributors to re-re-re-check them.
  3. they should be replaced with relevant info.

So I adopted the message:

```
# 2020-06-22: NOTE: > 0.4.0 => rm Jailbreak
```

So the regex and the check against the version is needed.
