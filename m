From: "pstch" <pstch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: unify virtual console options
Date: Tue, 19 Nov 2019 07:38:36 +0000
Message-ID: <71473.c555374569@nixpkgs.nixlore.dev>
In-Reply-To: <71473@nixpkgs.nixlore.dev>
References: <71473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71473#issuecomment-555374569
X-GitHub-Login: pstch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [X] changes are backward compatible : _no, options were renamed_
- [X] renamed options are declared with `mkRenamedOptionModule`
- [X] changes that are not backward compatible are documented in release notes
- [X] module tests succeed on linux amd64 : _not applicable_
- [X] options types are appropriate : _no change_
- [X] options description is set : _no change_
- [X] options example is provided : _no change_
- [X] documentation affected by the changes is updated : _manual not affected_

##### Possible improvements

 - as this PR changes important options that are defined in many configurations, it may be better to isolate it from the changes to the color palette application
