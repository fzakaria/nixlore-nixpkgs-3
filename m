From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.local-audio-yomichan: fix darwin db init
Date: Tue, 15 Dec 2026 13:50:29 +0000
Message-ID: <600400.r6352374502@nixpkgs.nixlore.dev>
In-Reply-To: <600400@nixpkgs.nixlore.dev>
References: <600400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600400#pullrequestreview-6352374502
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I built on `aarch64-darwin`.
on master I got:
```
FileNotFoundError: '/homeless-shelter/Library/Application Support/local-audio-yomichan/entries_version.txt
```

On this PR, I got:
```
Finished initializing database!, and user_files/entries.db is created (28 KB)
```

Reviewed-by: naderhaj <naderhaj@users.noreply.github.com>
