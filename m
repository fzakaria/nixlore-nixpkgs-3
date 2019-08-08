From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrap some utilities in flent ?
Date: Thu, 08 Aug 2019 20:15:07 +0000
Message-ID: <41521.c519670949@nixpkgs.nixlore.dev>
In-Reply-To: <41521@nixpkgs.nixlore.dev>
References: <41521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41521#issuecomment-519670949
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto can we resurrect this issue? I think we should probably add the tools as dependencies so that they will be available for use. We can add a flent-gui if necessary to get a package that only had that if necessary. I'm not sure why we want to wrap flent? So that it will refer to the versions of the tools it depends on?
