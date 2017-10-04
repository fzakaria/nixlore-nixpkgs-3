From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonfire: init at 0.0.7
Date: Wed, 04 Oct 2017 10:06:04 +0000
Message-ID: <29813.c334109539@nixpkgs.nixlore.dev>
In-Reply-To: <29813@nixpkgs.nixlore.dev>
References: <29813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29813#issuecomment-334109539
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@womfoo try putting "unstable" in `pname` so that pip gets the date as the version:

```
version = "2017-01-19";
pname = "bonfire-unstable";
```
