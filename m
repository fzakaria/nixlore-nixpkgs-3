From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix id mismatches
Date: Mon, 09 Mar 2015 10:25:42 +0000
Message-ID: <6722.c77829627@nixpkgs.nixlore.dev>
In-Reply-To: <6722@nixpkgs.nixlore.dev>
References: <6722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6722#issuecomment-77829627
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra what determines whether a static uid/gid is "needed"? (I don't quite get why any of it is defined up-front, except where necessary to refer to an id before the system is fully initialised, I suppose).
