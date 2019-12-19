From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.m3u8: init at 0.5.2
Date: Thu, 19 Dec 2019 23:10:55 +0000
Message-ID: <74110.r334990376@nixpkgs.nixlore.dev>
In-Reply-To: <74110@nixpkgs.nixlore.dev>
References: <74110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74110#pullrequestreview-334990376
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
pytest tests/test_{parser,model,variant_m3u8}.py
```
runs the same tests as 
```
pytest tests/test_parser.py
pytest tests/test_model.py
 pytest tests/test_variant_m3u8.py
```
but it collects them all into a single run (which is easier to digest)
