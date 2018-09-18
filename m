From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Feature/git annex remote google
Date: Tue, 18 Sep 2018 07:51:15 +0000
Message-ID: <46554.c422291853@nixpkgs.nixlore.dev>
In-Reply-To: <46554@nixpkgs.nixlore.dev>
References: <46554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46554#issuecomment-422291853
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this should be fixed:

```
Processing ./tenacity-5.0.2-py2.py3-none-any.whl
Collecting monotonic>=0.6; python_version == "2.7" (from tenacity==5.0.2)
  Could not find a version that satisfies the requirement monotonic>=0.6; python_version == "2.7" (from tenacity==5.0.2) (from versions: )
No matching distribution found for monotonic>=0.6; python_version == "2.7" (from tenacity==5.0.
```
