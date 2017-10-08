From: "louiz" <louiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] biboumi: init at 6.1
Date: Sun, 08 Oct 2017 12:57:12 +0000
Message-ID: <30193.c335004898@nixpkgs.nixlore.dev>
In-Reply-To: <30193@nixpkgs.nixlore.dev>
References: <30193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30193#issuecomment-335004898
X-GitHub-Login: louiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This service could be also changed to use the new DynamicUser, but this could actually proposed to upstream.

Would that also work for the case where the process needs to read and write into /var/lib/biboumi, to save its database?
And what are the advantages of DynamicUser?
