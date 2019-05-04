From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a programs.podman module
Date: Sat, 04 May 2019 11:33:04 +0000
Message-ID: <54925.r233732905@nixpkgs.nixlore.dev>
In-Reply-To: <54925@nixpkgs.nixlore.dev>
References: <54925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54925#pullrequestreview-233732905
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Running as root works without issue.

Rootless mode seems to have additional issues with version 1.2.0 then the ones already described.

I get the following two errors when trying to pull an image:

`cannot find mappings for user pascal: No subuid ranges found for user "pascal" in /etc/subuid`
and
`using rootless single mapping into the namespace. This might break some images. Check /etc/subuid and /etc/subgid for adding subids`

But I think we can look into rootles mode in a separate PR.

Reviewed-by: bachp <bachp@users.noreply.github.com>
