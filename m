From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/systemd: enable systemd cgroup accounting by default
Date: Tue, 27 Aug 2019 09:36:12 +0000
Message-ID: <66984.c525223411@nixpkgs.nixlore.dev>
In-Reply-To: <66984@nixpkgs.nixlore.dev>
References: <66984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66984#issuecomment-525223411
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmahut the systemd test is still broken in master (as written in the comment above), but the newly added subtest does work.

If we're fine with this PR, we should merge it.

I opened https://github.com/NixOS/nixpkgs/issues/67555 to track the systemd vm test breakage on master.
