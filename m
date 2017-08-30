From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Tensorflow1.3 dependencies
Date: Wed, 30 Aug 2017 07:41:03 +0000
Message-ID: <28530.c325909428@nixpkgs.nixlore.dev>
In-Reply-To: <28530@nixpkgs.nixlore.dev>
References: <28530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28530#issuecomment-325909428
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Do you think that this PR could be accepted in the current state? I've dropped the extra bleach version. What remains is I believe rather uncontroversial:

- update version of markdown
- add newest protobuf version
- add newest cudnn version
- add weakref backport
