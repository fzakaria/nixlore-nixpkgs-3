From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] DataDog Agent v6
Date: Fri, 08 Jun 2018 20:02:08 +0000
Message-ID: <40399.c395874286@nixpkgs.nixlore.dev>
In-Reply-To: <40399@nixpkgs.nixlore.dev>
References: <40399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40399#issuecomment-395874286
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a build failure when I build from the PR as well as via a `nox-review`:
```
Collecting requests (from datadog-checks-base==1.2.2)
  Could not find a version that satisfies the requirement requests (from datadog-checks-base==1.2.2) (from versions: )
No matching distribution found for requests (from datadog-checks-base==1.2.2)
```

I added `requests` to the datadog-checks-base derivation and it builds and works.
