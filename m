From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why can't Linux be built remotely?
Date: Thu, 16 Jun 2016 08:20:06 +0000
Message-ID: <16263.c226419117@nixpkgs.nixlore.dev>
In-Reply-To: <16263@nixpkgs.nixlore.dev>
References: <16263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16263#issuecomment-226419117
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may be due to 1f84e43239bc2a707c30c0d7bca47801e4df5a78. You need to have a remote machine with the feature `big-parallel`.
