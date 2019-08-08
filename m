From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elpi: 1.4.1 -> 1.6.0, and coq-elpi
Date: Thu, 08 Aug 2019 19:07:13 +0000
Message-ID: <66183.r272775994@nixpkgs.nixlore.dev>
In-Reply-To: <66183@nixpkgs.nixlore.dev>
References: <66183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66183#pullrequestreview-272775994
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mostly personal preference.

However, you should separate out the maintainer entry, the bump, and coq-elpi in their own commits.
```
maintainers: add cohencyril
elpi: 1.4.1 -> 1.6.0
coq-elpi: init at unstable-2019-08-02
```
