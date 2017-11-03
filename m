From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapraid: fix release checksum
Date: Fri, 03 Nov 2017 15:49:04 +0000
Message-ID: <31177.c341743323@nixpkgs.nixlore.dev>
In-Reply-To: <31177@nixpkgs.nixlore.dev>
References: <31177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31177#issuecomment-341743323
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we have pushed snapraid 11.1 on 2017-04-03 and their v11.1 tag contains commits from 2017-05-13, they have moved the tag. I think that we should add a comment that their tags can not be trusted (maybe with a link to this issue), and set `rev = "commit hash"`.
