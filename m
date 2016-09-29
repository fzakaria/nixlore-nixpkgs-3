From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm: Fix regression from 29caa185a7e4aaa0d621a4f117f3e8f653261fda
Date: Thu, 29 Sep 2016 20:23:39 +0000
Message-ID: <19054.c250580444@nixpkgs.nixlore.dev>
In-Reply-To: <19054@nixpkgs.nixlore.dev>
References: <19054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19054#issuecomment-250580444
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrading to a blocker to get some eyes. Without some sort of fix, users of something like i3 and what-not are going to upgrade to 16.09 and have only xterm running. I don't mind what the decision is on how to resolve this but I don't think it is wrong to let this get released without either a release note or a code change.
