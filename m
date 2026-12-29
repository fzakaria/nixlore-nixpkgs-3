From: "Jerryx0709" <Jerryx0709@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lycheeslicer: 7.6.6 -> 8.0.8
Date: Tue, 29 Dec 2026 16:34:42 +0000
Message-ID: <602754.rc5088355334@nixpkgs.nixlore.dev>
In-Reply-To: <602754.patch.8fa380332d1d@nixpkgs.nixlore.dev>
References: <602754@nixpkgs.nixlore.dev> <602754.patch.8fa380332d1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602754#discussion_r5088355334
X-GitHub-Login: Jerryx0709
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229163442.JYYA3MjfWH1Rcd0AV-iKskJTXuN1aMYrtH7q7sS19uQ@z>

> diff --git a/pkgs/by-name/ly/lycheeslicer/package.nix b/pkgs/by-name/ly/lycheeslicer/package.nix

```suggestion
    url = "https://mango-lychee.nyc3.cdn.digitaloceanspaces.com/LycheeSlicer-${version}-linux-x86_64.AppImage";
```
.GLIBC-235 was removed from the url in 8.0.8
