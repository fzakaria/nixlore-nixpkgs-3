From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burp: 2.1.32 -> 2.2.4
Date: Fri, 07 Sep 2018 19:05:53 +0000
Message-ID: <46298.c419536301@nixpkgs.nixlore.dev>
In-Reply-To: <46298@nixpkgs.nixlore.dev>
References: <46298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46298#issuecomment-419536301
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji Yes, we can add [Repology rules](https://github.com/repology/repology-rules) that indicate which versions are stable. Unfortunately, it looks like the developer of burp is not following a versioning scheme that allows systematic indication of the stable release, so we'd have to do it on a case-by-case basis.

I've opened an [issue on the burp repo](https://github.com/grke/burp/issues/757) asking them to consider adopting a version scheme that indicates stability, like the GNOME project.
