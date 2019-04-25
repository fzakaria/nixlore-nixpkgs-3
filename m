From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lorri: init at 2019-04-24
Date: Thu, 25 Apr 2019 17:03:05 +0000
Message-ID: <60211.r230772030@nixpkgs.nixlore.dev>
In-Reply-To: <60211@nixpkgs.nixlore.dev>
References: <60211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60211#pullrequestreview-230772030
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the PR, but we don’t want to add lorri to nixpkgs yet, because it is not yet stable; people should use the installation instructions provided on the project page.

I suggest adding the lorri attribute anyhow, but like that:

```
lorri = throw "lorri is not stable yet. Please go to https://github.com/target/lorri and follow the installation instructions there for the time being"
```
