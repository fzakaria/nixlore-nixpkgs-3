From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] addPassthru: fix argument order
Date: Thu, 25 Jan 2018 11:40:42 +0000
Message-ID: <34245.c360442685@nixpkgs.nixlore.dev>
In-Reply-To: <34245@nixpkgs.nixlore.dev>
References: <34245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34245#issuecomment-360442685
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right.  I was focusing too much of the last part of the long-running PR.

I would think that a few months is enough to adapt; it's not a function I'd expect to be used often.  When you switch from one stable to another and get a weird error, I'd expect you to look into the _incompatible changes_ section of release notes.  (Well, I'd personally do that even before attempting the switch, if it was a production-class system.)
