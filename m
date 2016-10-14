From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: determine whether libGL.so.1 is present
Date: Fri, 14 Oct 2016 08:55:01 +0000
Message-ID: <19518.c253745287@nixpkgs.nixlore.dev>
In-Reply-To: <19518@nixpkgs.nixlore.dev>
References: <19518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19518#issuecomment-253745287
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, we could `wrapProgram` it to add such a check for that path and barf with a somewhat useful message. `good-first-bug`
