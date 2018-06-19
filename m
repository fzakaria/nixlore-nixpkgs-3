From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: split utilities to a bin output
Date: Tue, 19 Jun 2018 16:51:18 +0000
Message-ID: <42193.c398468793@nixpkgs.nixlore.dev>
In-Reply-To: <42193@nixpkgs.nixlore.dev>
References: <42193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42193#issuecomment-398468793
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, please base your commit on staging (force-push) and change the target branch of this PR to staging (via edit). The reason for this is because this is a mass rebuild (see the labels) and should therefore be prebuilt by hydra from the staging branch before hitting master so people using master don't have to rebuild the world. :)
