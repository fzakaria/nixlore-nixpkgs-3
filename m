From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql module: add option to bind to an address
Date: Fri, 16 Jun 2017 21:50:05 +0000
Message-ID: <26598.c309142362@nixpkgs.nixlore.dev>
In-Reply-To: <26598@nixpkgs.nixlore.dev>
References: <26598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26598#issuecomment-309142362
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@moretea what do you have in mind? A dedicated test just for this might be considered excessive. Perhaps the existing test could be modified to use the bind option to ensure that code path is excercised.
