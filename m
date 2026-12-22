From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.google-genai: 2.33.0 -> 3.9.0
Date: Tue, 22 Dec 2026 18:41:15 +0000
Message-ID: <602187.rc5022157373@nixpkgs.nixlore.dev>
In-Reply-To: <602187.patch.bd8e88cf5492@nixpkgs.nixlore.dev>
References: <602187@nixpkgs.nixlore.dev> <602187.patch.bd8e88cf5492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602187#discussion_r5022157373
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
> @@ -60,6 +60,11 @@
>  - `python3Packages.icalendar` 7.3.2 parses strings passed to `Component.from_ical()` as calendar data. To read a file, pass a `pathlib.Path` object.
>    See the [upstream changelog](https://github.com/PyCalendar/icalendar/blob/v7.3.2/CHANGES.rst#731-2026-11-20).
>  
> +- `python3Packages.google-genai` has been updated from 2.33.0 to 3.9.0, which contains breaking changes.

```suggestion
- `python3Packages.google-genai` has been updated from 2.33.0 to 3.x and contains breaking changes.
```

We'll bump past 3.9.0 (upstream is already at 3.12.0).
