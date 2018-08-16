From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] DataDog Agent v6
Date: Thu, 16 Aug 2018 13:47:54 +0000
Message-ID: <40399.c413551559@nixpkgs.nixlore.dev>
In-Reply-To: <40399@nixpkgs.nixlore.dev>
References: <40399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40399#issuecomment-413551559
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @tazjin. 

I am using the following (I don't like a moving target):

```
  # repository containing datadog package version 6
  src_datadog_6 = bootstrap.fetchFromGitHub {
    owner = "NixOS";
    repo  = "nixpkgs";
    rev = "b7e50d52f018d0670614a58851b4fc2c0f93818b";
    sha256 = "0gwgflq4v9zyflpfrqdnzqwk9sfvn7aqy39m0vwbrhvlz3h8dwb2";
  };
```
