From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dos2unix: 7.5.7 -> 7.5.8
Date: Mon, 14 Dec 2026 10:08:29 +0000
Message-ID: <602242.rc4911277170@nixpkgs.nixlore.dev>
In-Reply-To: <602242.patch.c377457a2cf4@nixpkgs.nixlore.dev>
References: <602242@nixpkgs.nixlore.dev> <602242.patch.c377457a2cf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602242#discussion_r4911277170
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dos2unix/package.nix b/pkgs/by-name/do/dos2unix/package.nix

```suggestion
    changelog = "https://waterlander.net/dos2unix/doc/NEWS.txt";
```

It's been several days, and the sourceforce repo has not been tagged with the update yet. I think it's fine to leave the mirror, as it is a secondary source, but the changelog should be fixed. There appears to be no way to directly view the contents of old versions on the website (including NEWS.txt), so this news.txt contains the changelog for all versions, including future ones.
