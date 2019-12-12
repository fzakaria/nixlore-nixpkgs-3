From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-adfs: 1.19.1 -> 1.20.0; fix build
Date: Thu, 12 Dec 2019 00:35:59 +0000
Message-ID: <75536.r330932521@nixpkgs.nixlore.dev>
In-Reply-To: <75536@nixpkgs.nixlore.dev>
References: <75536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75536#pullrequestreview-330932521
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

commit should be:
```
pythonPackages.aws-adfs: 1.19.1 -> 1.20.0; fix build
```

otherwise LGTM
