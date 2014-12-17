From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Create service abstraction layer (proposal, prototype)
Date: Wed, 17 Dec 2014 09:36:53 +0000
Message-ID: <5246.c67297748@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246#issuecomment-67297748
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> New supervisors should translate from SAL in the same way for every service, i.e. there must be a single function sal -> supervisor. The only maintenance burden is that single function. 

I agree; I just explained why I think that there should be a clear line
between SAL definitions (that just provide as much information as anyone
cared to add) and the libraries around SAL that generate the actual 
definitions for immediate use.
