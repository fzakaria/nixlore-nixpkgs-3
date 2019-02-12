From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 18.09.1 -> 18.09.2
Date: Tue, 12 Feb 2019 08:25:48 +0000
Message-ID: <55625.c462663639@nixpkgs.nixlore.dev>
In-Reply-To: <55625@nixpkgs.nixlore.dev>
References: <55625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55625#issuecomment-462663639
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream does some weird git-bundle gymnastics in order to get the correct runc revision, but I'm pretty sure I got it right. Verification would be appreciated: https://github.com/docker/docker-ce/commit/e4931e664feac6fa8846f3f04268a0cc98822549#diff-9f3e85b3e5dd57d45832939603ad323eR25
