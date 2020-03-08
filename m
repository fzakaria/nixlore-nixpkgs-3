From: "lucafavatella" <lucafavatella@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Updating android sdk and related tools to version 26.
Date: Sun, 08 Mar 2020 14:48:06 +0000
Message-ID: <36112.r370834529@nixpkgs.nixlore.dev>
In-Reply-To: <36112@nixpkgs.nixlore.dev>
References: <36112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36112#pullrequestreview-370834529
X-GitHub-Login: lucafavatella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eskimor Could you please consider closing this PR? Please find analysis below.

----

Based on PR title and quick review of PR content, I understand intention of this PR is to update Android-related dev tools to version 26. Based on current master branch, the changes of this PR are superseded.

In the comments of this PR in Oct 2018 there were concerns re license - e.g.:
> Furthermore, there is something else you need to take into account -- the newer Android SDK's license has changed and mandates people to accept an EULA. This means that in Nixpkgs, we must prevent the SDK from being downloaded automatically because this violates the terms and conditions.

EULA-related changes were introduced in 2019 e.g. https://github.com/NixOS/nixpkgs/pull/54915 so the comments in this PR are superseded.
