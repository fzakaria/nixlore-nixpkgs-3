From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stat: unrecognized option '--printf'
Date: Tue, 05 Feb 2019 15:18:04 +0000
Message-ID: <55272.c460675883@nixpkgs.nixlore.dev>
In-Reply-To: <55272@nixpkgs.nixlore.dev>
References: <55272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55272#issuecomment-460675883
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This usually happens because the stat from busybox does not accept all of the options of the one from coreutils. Not sure why busybox is getting into the path here though.
