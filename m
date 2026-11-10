From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindery: init at 1.56.0
Date: Tue, 10 Nov 2026 20:00:49 +0000
Message-ID: <581268.c6777852925@nixpkgs.nixlore.dev>
In-Reply-To: <581268@nixpkgs.nixlore.dev>
References: <581268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581268#issuecomment-6777852925
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261110200049.NVezXbKgBP0OfgAFA37FnAEJ62Bl67EyeH38kDMh8x4@z>

There is also this:
```nix
__darwinAllowLocalNetworking = true;
```
Might fix the listen tcp6 error in the tests. But that might be only part of the issue. Might be worth a try, maybe.
