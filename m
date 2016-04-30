From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iscsiadm can't load modules, so let's update open-iscsi and patch it.
Date: Sat, 30 Apr 2016 17:17:37 +0000
Message-ID: <15060.c215979877@nixpkgs.nixlore.dev>
In-Reply-To: <15060@nixpkgs.nixlore.dev>
References: <15060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15060#issuecomment-215979877
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/open-iscsi/open-iscsi/commit/63d086c9cb84b881e13ce8a5b4ddb80234948258 is to blame which removes -static upstream without any remark why that was.

There doesn't seem to be a way to add "-static" just for iscsistart. Should we just prepare an individual patch?
