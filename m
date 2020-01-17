From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notion: 3-2017050501 -> 3-2019050101
Date: Fri, 17 Jan 2020 11:28:11 +0000
Message-ID: <77855.c575589311@nixpkgs.nixlore.dev>
In-Reply-To: <77855@nixpkgs.nixlore.dev>
References: <77855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77855#issuecomment-575589311
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@raboof , many thanks to look at us at NixOS community! In behalf of all, welcome to our repo :)

> Where did you hear about "3-20200107"?

I use a script called `nix-prefetch-git` (it can be installed via `nix-env`, as usual). When I run the script, this is the output:

```json
{
  "url": "https://github.com/raboof/notion",
  "rev": "8d719dff20f2186a6e0c4e5cf5486da785857d5b",
  "date": "2020-01-07T19:40:19+01:00",
  "sha256": "1rlbhknjz4fx55lb4g7z746f32p4mxwzns244slggpr5ba51ivfg",
  "fetchSubmodules": false
}
```

By default it tries the master branch, showing the corresponding date.

> I guess we should compare these and merge once we release Notion 4?

My PR is a cleanup. It will make the transition to Notion4 smoother.
